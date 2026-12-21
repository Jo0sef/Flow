// Flow extractors. Plain JavaScript, run inside the app (JavaScriptCore).
// Updatable: Settings > Downloads > Update extractors fetches the newest copy of this file.
// Bridge provided by the app: http({url, method, headers, body}) -> Promise<{status, headers, text, url}>
// Each extractor returns {title, thumb, duration, uploader, formats:[...]}
// format: {id, kind:'muxed'|'video'|'audio', label, detail, ext, size, height, url, headers}
var FLOW_VERSION = 20;
// FLOW_MIN_NATIVE (optional): lowest app native level this file needs. Older apps skip the file.
function flowSelfTest() { return typeof http === "function" && typeof flowExtract === "function"; }
var UA_IOS = 'Mozilla/5.0 (iPhone; CPU iPhone OS 16_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.0 Mobile/15E148 Safari/604.1';
var UA_DESK = 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.0 Safari/605.1.15';

function fixEsc(s) {
  return s.replace(/\\u([0-9a-fA-F]{4})/g, function (m, h) { return String.fromCharCode(parseInt(h, 16)); })
          .replace(/\\\//g, '/').replace(/\\"/g, '"').replace(/&amp;/g, '&').replace(/\\\\/g, '\\');
}
function human(n) { return n; }
// The iOS bridge has no timer and Android's WebView does, so retries are spaced where a timer exists.
function flowSleep(ms) { return new Promise(function (res) { if (typeof setTimeout === 'function') setTimeout(res, ms); else res(); }); }

// ---------- YouTube ----------
function ytId(u) {
  var m = u.match(/(?:youtu\.be\/|[?&]v=|\/shorts\/|\/embed\/|\/live\/|\/v\/)([A-Za-z0-9_-]{11})/);
  return m ? m[1] : null;
}
var YT_CLIENTS = [
  { name: 'visionos', ctx: { clientName: 'VISIONOS', clientVersion: '1.02', deviceMake: 'Apple', deviceModel: 'RealityDevice17,1', osName: 'visionOS', osVersion: '26.5.23O471', hl: 'en' }, num: '101',
    ua: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 15_7_3) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.0 Safari/605.1.15' },
  { name: 'android_vr', ctx: { clientName: 'ANDROID_VR', clientVersion: '1.60.19', deviceMake: 'Oculus', deviceModel: 'Quest 3', osName: 'Android', osVersion: '12L', androidSdkVersion: 32, hl: 'en' }, num: '28',
    ua: 'com.google.android.apps.youtube.vr.oculus/1.60.19 (Linux; U; Android 12L; eureka-user Build/SQ3A.220605.009.A1) gzip' },
  { name: 'ios', ctx: { clientName: 'IOS', clientVersion: '20.10.4', deviceMake: 'Apple', deviceModel: 'iPhone16,2', osName: 'iPhone', osVersion: '18.3.2.22D82', hl: 'en' }, num: '5',
    ua: 'com.google.ios.youtube/20.10.4 (iPhone16,2; U; CPU iOS 18_3_2 like Mac OS X;)' },
  { name: 'android', ctx: { clientName: 'ANDROID', clientVersion: '20.10.38', androidSdkVersion: 30, osName: 'Android', osVersion: '11', hl: 'en' }, num: '3',
    ua: 'com.google.android.youtube/20.10.38 (Linux; U; Android 11) gzip' },
  { name: 'mweb', ctx: { clientName: 'MWEB', clientVersion: '2.20250312.01.00', hl: 'en' }, num: '2',
    ua: 'Mozilla/5.0 (iPhone; CPU iPhone OS 16_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.6 Mobile/15E148 Safari/604.1' },
  { name: 'tv_embedded', ctx: { clientName: 'TVHTML5_SIMPLY_EMBEDDED_PLAYER', clientVersion: '2.0', hl: 'en' }, num: '85', third: true,
    ua: 'Mozilla/5.0 (PlayStation; PlayStation 4/12.00) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/15.4 Safari/605.1.15' }
];
var YT_VISITOR = null;
async function ytVisitor() {
  if (YT_VISITOR !== null) return YT_VISITOR;
  YT_VISITOR = '';
  try {
    var r = await http({ url: 'https://www.youtube.com/', timeout: 8, headers: { 'User-Agent': UA_DESK, 'Accept-Language': 'en-US,en;q=0.9' } });
    var m = (r.text || '').match(/"visitorData"\s*:\s*"([^"]+)"/) || (r.text || '').match(/"VISITOR_DATA"\s*:\s*"([^"]+)"/);
    if (m) YT_VISITOR = m[1];
  } catch (e) { }
  return YT_VISITOR;
}
async function ytPlayer(id, c, vd) {
  var cl = JSON.parse(JSON.stringify(c.ctx)); if (vd) cl.visitorData = vd;
  var hd = { 'Content-Type': 'application/json', 'User-Agent': c.ua, 'X-YouTube-Client-Name': c.num, 'X-YouTube-Client-Version': c.ctx.clientVersion, 'Origin': 'https://www.youtube.com' };
  if (vd) hd['X-Goog-Visitor-Id'] = vd;
  var r = await http({ url: 'https://www.youtube.com/youtubei/v1/player?prettyPrint=false', method: 'POST', timeout: 8, headers: hd,
    body: JSON.stringify({ context: c.third ? { client: cl, thirdParty: { embedUrl: 'https://www.youtube.com/watch?v=' + id } } : { client: cl }, videoId: id, contentCheckOk: true, racyCheckOk: true }) });
  if (r.status !== 200) throw new Error('YouTube HTTP ' + r.status);
  return JSON.parse(r.text);
}
async function ytProbe(u, h) {
  var t0 = Date.now();
  try { var r = await http({ url: u, timeout: 6, headers: Object.assign({ Range: 'bytes=0-1' }, h) }); return { s: r.status, ms: Date.now() - t0 }; }
  catch (e) { return { s: 0, ms: Date.now() - t0, err: String((e && e.message) || e).slice(0, 60) }; }
}
// raw TCP+TLS probe made by the app (can force IPv4 / IPv6 / mobile data). Absent in older app builds.
function rawProbe(u, o) {
  return new Promise(function (res) {
    if (typeof __raw !== 'function') { res({ error: 'n/a' }); return; }
    var m = u.match(/^https:\/\/([^\/]+)(\/.*)$/); if (!m) { res({ error: 'bad url' }); return; }
    __raw({ host: o.host || m[1], path: m[2], family: o.family || 'any', range: o.range !== false, ua: o.ua, timeout: 5 }, function (r) { res(r || { error: 'none' }); });
  });
}
function rawDesc(label, r) {
  if (!r || r.error === 'n/a') return label + ': n/a';
  return label + ': ' + (r.status ? ('HTTP ' + r.status) : ('error ' + r.error)) + (r.addr ? (' ' + r.addr) : '') + ' ' + (r.ms || 0) + 'ms';
}
function gvHost(u) { var m = u.match(/^https:\/\/([^\/]+)\//); return m ? m[1] : ''; }
async function youtube(url) {
  var id = ytId(url);
  if (!id) throw new Error('Could not find the video id in this link');
  var d = null, lastReason = '', cands = [], plog = [], diagDone = false, allErr = true, loginCount = 0, ageGate = false;
  for (var i = 0; i < YT_CLIENTS.length && !d; i++) {
    try {
      var tp = Date.now();
      var j = await ytPlayer(id, YT_CLIENTS[i]);
      var st = j.playabilityStatus && j.playabilityStatus.status;
      if (st === 'LOGIN_REQUIRED') {
        loginCount++;
        var vd = await ytVisitor();
        if (vd) { j = await ytPlayer(id, YT_CLIENTS[i], vd); st = j.playabilityStatus && j.playabilityStatus.status; plog.push(YT_CLIENTS[i].name + ': retried with visitor id -> ' + st); }
      }
      if (st === 'OK' && j.streamingData && (j.streamingData.adaptiveFormats || j.streamingData.formats)) {
        var fl = (j.streamingData.adaptiveFormats || []).concat(j.streamingData.formats || []).filter(function (f) { return f.url; });
        if (fl.length) {
          j.__client = YT_CLIENTS[i];
          var pf = fl.filter(function (f) { return (f.mimeType || '').indexOf('audio/mp4') === 0; })[0] || fl[0];
          var ua = YT_CLIENTS[i].ua;
          var pr = await ytProbe(pf.url, { 'User-Agent': ua });
          var ps = pr.s;
          plog.push(YT_CLIENTS[i].name + ': player ok (' + (Date.now() - tp - pr.ms) + 'ms), probe ' + (ps || ('error: ' + pr.err)) + ' (' + pr.ms + 'ms) host ' + gvHost(pf.url).slice(0, 14));
          j.__probe = ps; if (ps === 200 || ps === 206) { d = j; break; }
          if (ps) allErr = false;
          if (!diagDone && !ps) {
            diagDone = true;
            var rd = pf.url.replace(/^https:\/\/[^\/]+/, 'https://redirector.googlevideo.com');
            var rs = await Promise.all([rawProbe(pf.url, { family: '4', ua: ua }), rawProbe(pf.url, { family: '6', ua: ua }), rawProbe(pf.url, { family: 'any', range: false, ua: ua }),
              rawProbe(pf.url, { family: 'cell', ua: ua }), rawProbe(rd, { family: 'any', ua: ua }), ytProbe(rd, { 'User-Agent': ua })]);
            plog.push('raw ' + [rawDesc('IPv4', rs[0]), rawDesc('IPv6', rs[1]), rawDesc('GET no range', rs[2]), rawDesc('mobile data', rs[3]), rawDesc('redirector raw', rs[4])].join(', ') + ', redirector via URLSession: ' + (rs[5].s || ('error ' + rs[5].err)) + ' (' + rs[5].ms + 'ms)');
            if (rs[5].s === 200 || rs[5].s === 206) {
              // the cache node does not answer but the generic Google host does: use it for every stream
              [j.streamingData.adaptiveFormats || [], j.streamingData.formats || []].forEach(function (arr) { arr.forEach(function (f) { if (f.url) f.url = f.url.replace(/^https:\/\/[^\/]+/, 'https://redirector.googlevideo.com'); }); });
              j.__probe = rs[5].s; j.__redir = true; d = j; break;
            }
          }
          cands.push(j); lastReason = 'the stream was refused (HTTP ' + ps + ') with the ' + YT_CLIENTS[i].name + ' client';
          continue;
        }
      }
      lastReason = (j.playabilityStatus && (j.playabilityStatus.reason || st)) || 'unavailable';
      if (/age|inappropriate/i.test(String((j.playabilityStatus && (j.playabilityStatus.reason || '')) || '')) && st === 'LOGIN_REQUIRED') ageGate = true;
      plog.push(YT_CLIENTS[i].name + ': ' + String(st || 'no streams') + ' (' + (Date.now() - tp) + 'ms)');
    } catch (e) { lastReason = String(e.message || e); plog.push(YT_CLIENTS[i].name + ': ' + String(e.message || e).slice(0, 60) + ' (' + (Date.now() - tp) + 'ms)'); }
  }
  if (!d && cands.length && allErr) {
    throw new Error('YouTube is blocking this connection: the video server does not answer from your network. Try mobile data or a VPN. [' + plog.join(' | ') + ']');
  }
  if (!d && cands.length) d = cands[0];
  if (!d && ageGate) throw new Error('AGE_RESTRICTED: this video is age-restricted and YouTube needs a signed-in account to play it.');
  if (!d) throw new Error('YouTube: ' + lastReason);
  var probeStatus = d.__probe || 0;
  var vd = d.videoDetails || {};
  var thumbs = (vd.thumbnail && vd.thumbnail.thumbnails) || [];
  var out = { title: vd.title || 'YouTube video', uploader: vd.author || '', duration: parseInt(vd.lengthSeconds || '0', 10),
    thumb: thumbs.length ? thumbs[thumbs.length - 1].url : ('https://i.ytimg.com/vi/' + id + '/hqdefault.jpg'), formats: [] };
  var hdr = { 'User-Agent': d.__client.ua };
  var all = (d.streamingData.adaptiveFormats || []).concat(d.streamingData.formats || []);
  var bestAudio = null;
  all.forEach(function (f) {
    if (!f.url) return;
    var mt = f.mimeType || '';
    if (mt.indexOf('audio/mp4') === 0) {
      var br = f.bitrate || 0;
      if (!bestAudio || br > bestAudio.bitrate || (f.itag === 140 && bestAudio.bitrate <= br)) bestAudio = f;
    }
  });
  if (bestAudio) out.formats.push({ id: 'a' + bestAudio.itag, kind: 'audio', label: 'M4A', detail: 'AAC audio', ext: 'm4a', size: parseInt(bestAudio.contentLength || '0', 10), url: bestAudio.url, headers: hdr, chunk: 8000000 });
  var seen = {};
  all.forEach(function (f) {
    if (!f.url) return;
    var mt = f.mimeType || '';
    if (mt.indexOf('video/mp4') !== 0 || mt.indexOf('avc1') < 0) return;
    var h = f.height || 0, key = h + (f.audioQuality ? 'm' : 'v');
    if (seen[key]) return; seen[key] = 1;
    var fps = f.fps && f.fps > 30 ? (' ' + f.fps + 'fps') : '';
    if (f.audioQuality) {
      out.formats.push({ id: 'm' + f.itag, kind: 'muxed', label: h + 'p' + fps, detail: 'MP4', ext: 'mp4', height: h, size: parseInt(f.contentLength || '0', 10), url: f.url, headers: hdr, chunk: 8000000 });
    } else if (bestAudio) {
      var sz = parseInt(f.contentLength || '0', 10) + parseInt(bestAudio.contentLength || '0', 10);
      out.formats.push({ id: 'v' + f.itag, kind: 'video', label: h + 'p' + fps, detail: 'MP4 (H.264 + AAC)', ext: 'mp4', height: h, size: sz, url: f.url, headers: hdr, chunk: 8000000,
        audio: { url: bestAudio.url, size: parseInt(bestAudio.contentLength || '0', 10), headers: hdr, chunk: 8000000 } });
    }
  });
  var hi = 0;
  all.forEach(function (f) { if ((f.height || 0) > hi) hi = f.height; });
  out.note = hi > 1080 ? ('Higher qualities up to ' + hi + 'p exist but use VP9/AV1, which iPhone cannot play. Flow offers up to 1080p.') : '';
  out.formats.forEach(function (f) { f.client = d.__client.name; f.probe = probeStatus; f.probelog = plog.join(' | '); });
  if (!out.formats.length) throw new Error('YouTube: no playable MP4 formats were returned');
  return out;
}

// ---------- YouTube playlists ----------
// A /playlist?list=... link returns {playlist:true, title, items:[{id,title,duration,thumb}]}; the app then extracts each video.
function plId(u){var m=u.match(/[?&]list=([A-Za-z0-9_-]+)/);return m?m[1]:null;}
async function ytBrowse(body){
  var r = await http({ url:'https://www.youtube.com/youtubei/v1/browse?prettyPrint=false', method:'POST', timeout:12,
    headers:{'Content-Type':'application/json','User-Agent':UA_DESK,'X-YouTube-Client-Name':'1','X-YouTube-Client-Version':'2.20250312.04.00','Origin':'https://www.youtube.com','Accept-Language':'en-US,en;q=0.9'},
    body: JSON.stringify(Object.assign({context:{client:{clientName:'WEB',clientVersion:'2.20250312.04.00',hl:'en',gl:'US'}}}, body))});
  if (r.status!==200) throw new Error('YouTube HTTP '+r.status);
  return JSON.parse(r.text);
}
function ytWalk(o, fn){ if(!o||typeof o!=='object')return; if(Array.isArray(o)){for(var i=0;i<o.length;i++)ytWalk(o[i],fn);return;} fn(o); for(var k in o)ytWalk(o[k],fn); }
function ytFindCont(j){
  var t=null;
  (function w(o){ if(!o||typeof o!=='object')return;
    if(Array.isArray(o)){
      var has=false,ci=null;
      for(var i=0;i<o.length;i++){ var e=o[i]; if(e&&typeof e==='object'){ if(e.lockupViewModel||e.playlistVideoRenderer)has=true; if(e.continuationItemRenderer)ci=e.continuationItemRenderer; if(e.continuationItemViewModel)ci=e.continuationItemViewModel; } }
      if(has&&ci){ ytWalk(ci,function(q){ if(q.continuationCommand&&q.continuationCommand.token) t=q.continuationCommand.token; }); }
    }
    for(var k in o)w(o[k]);
  })(j);
  return t;
}
function ytText(t){ if(!t)return ''; if(t.simpleText)return t.simpleText; if(t.runs)return t.runs.map(function(x){return x.text;}).join(''); return ''; }
async function ytNext(body){
  var r = await http({ url:'https://www.youtube.com/youtubei/v1/next?prettyPrint=false', method:'POST', timeout:12,
    headers:{'Content-Type':'application/json','User-Agent':UA_DESK,'X-YouTube-Client-Name':'1','X-YouTube-Client-Version':'2.20250312.04.00','Origin':'https://www.youtube.com','Accept-Language':'en-US,en;q=0.9'},
    body: JSON.stringify(Object.assign({context:{client:{clientName:'WEB',clientVersion:'2.20250312.04.00',hl:'en',gl:'US'}}}, body))});
  if (r.status!==200) throw new Error('YouTube HTTP '+r.status);
  return JSON.parse(r.text);
}
// A video based Mix (list=RD<videoId>): the next API returns about 25 videos per call; chain a few calls, cap at 50.
async function youtubeMix(listId, videoId){
  var items=[], seen={}, title='', from=videoId, rounds=0;
  while(items.length<50 && rounds<4){
    var j=await ytNext({videoId:from, playlistId:listId}); rounds++;
    var added=0, lastId=null;
    ytWalk(j,function(o){
      if(o.playlistPanelRenderer && !title) title=ytText(o.playlistPanelRenderer.title)||o.playlistPanelRenderer.title||'';
      if(o.playlistPanelVideoRenderer && o.playlistPanelVideoRenderer.videoId){
        var v=o.playlistPanelVideoRenderer; lastId=v.videoId; if(seen[v.videoId])return; seen[v.videoId]=1; added++;
        var th=(v.thumbnail&&v.thumbnail.thumbnails)||[]; var lt=ytText(v.lengthText), dur=0;
        if(lt){var p=lt.split(':'); if(p.every(function(x){return /^\d+$/.test(x);})) dur=p.reduce(function(a,x){return a*60+parseInt(x,10);},0);}
        items.push({id:v.videoId,title:ytText(v.title),duration:dur,thumb:th.length?th[th.length-1].url:'',playable:true});
      }
    });
    if(!added||!lastId||lastId===from) break;
    from=lastId;
  }
  if(!items.length) throw new Error('This Mix could not be read. Personal mixes (My Mix) need a signed-in account.');
  items=items.slice(0,50);
  return { playlist:true, mix:true, id:listId, title:title||'Mix', count:items.length, items:items };
}
async function youtubePlaylist(url){
  var id=plId(url); if(!id) throw new Error('No playlist id in this link.');
  var vq=(url.match(/[?&]v=([A-Za-z0-9_-]{11})/)||[])[1];
  if(/^RD/.test(id) && id.length===13 && (vq||id.slice(2))) return youtubeMix(id, vq||id.slice(2));
  var items=[], seen={}, title='', tok=null, pages=0;
  do {
    var j = await ytBrowse(tok?{continuation:tok}:{browseId:'VL'+id});
    tok=null; pages++;
    ytWalk(j,function(o){
      if(o.playlistVideoRenderer && o.playlistVideoRenderer.videoId){
        var v=o.playlistVideoRenderer; if(seen[v.videoId])return; seen[v.videoId]=1;
        var th=(v.thumbnail&&v.thumbnail.thumbnails)||[];
        items.push({id:v.videoId,title:ytText(v.title),duration:parseInt(v.lengthSeconds||'0',10)||0,thumb:th.length?th[th.length-1].url:'',playable:v.isPlayable!==false});
      }
      if(o.lockupViewModel && o.lockupViewModel.contentId && /VIDEO/.test(o.lockupViewModel.contentType||'') && !seen[o.lockupViewModel.contentId]){
        var lv=o.lockupViewModel; seen[lv.contentId]=1;
        var tt=(((lv.metadata||{}).lockupMetadataViewModel||{}).title||{}).content||'';
        var src=[],dur=0;
        ytWalk(lv.contentImage,function(q){ if(q.sources&&q.sources.length&&!src.length)src=q.sources; if(q.thumbnailBadgeViewModel&&q.thumbnailBadgeViewModel.text&&!dur){var p=String(q.thumbnailBadgeViewModel.text).split(':'); if(p.length>=2&&p.every(function(x){return /^\d+$/.test(x);})){dur=p.reduce(function(a,x){return a*60+parseInt(x,10);},0);}} });
        items.push({id:lv.contentId,title:tt,duration:dur,thumb:src.length?src[src.length-1].url:'',playable:true});
      }
      if(!title && o.pageHeaderRenderer && o.pageHeaderRenderer.pageTitle) title=o.pageHeaderRenderer.pageTitle;
      if(!title && o.playlistHeaderRenderer) title=ytText(o.playlistHeaderRenderer.title);
      if(!title && o.pageHeaderViewModel && o.pageHeaderViewModel.title && o.pageHeaderViewModel.title.dynamicTextViewModel) title=(o.pageHeaderViewModel.title.dynamicTextViewModel.text||{}).content||'';
    });
    tok=ytFindCont(j);
  } while(tok && pages<30 && items.length<1000);
  if(!items.length && /^RD/.test(id)) throw new Error('MIX_NEEDS_LOGIN: this Mix is personal or not available without signing in.');
  if(!items.length) throw new Error('This playlist is empty, private or not available.');
  return { playlist:true, id:id, title:title||'Playlist', count:items.length, items:items.filter(function(x){return x.playable;}) };
}

// ---------- X / Twitter ----------
function tweetId(u) { var m = u.match(/status(?:es)?\/(\d+)/); return m ? m[1] : null; }
// X shut the syndication endpoint to signed-out clients (it answers 403 to everything now), so it is
// tried first and then the public mirror is used. Both give the same shapes the app already understands.
async function twitter(url) {
  var id = tweetId(url);
  if (!id) throw new Error('Could not find the post id in this link');
  var first = null;
  try { return await twitterSyndication(id); } catch (e) { first = e; }
  try { return await twitterMirror(id); } catch (e) {
    if (/HTTP 404/.test(String(e.message))) throw e;   // the post really is gone or protected
    var a = String((first && first.message) || '').slice(0, 40), b = String(e.message || '').slice(0, 40);
    throw new Error('X_REFUSED: X did not answer for this post. It blocks signed-out requests, so this is not the link. [' + a + ' | ' + b + ']');
  }
}
async function twitterSyndication(id) {
  var token = ((Number(id) / 1e15) * Math.PI).toString(36).replace(/(0+|\.)/g, '');
  var r = await http({ url: 'https://cdn.syndication.twimg.com/tweet-result?id=' + id + '&lang=en&token=' + token, headers: { 'User-Agent': UA_DESK } });
  if (r.status !== 200) throw new Error('X: the post is not public or not available (HTTP ' + r.status + ')');
  var t = JSON.parse(r.text);
  var media = (t.mediaDetails || []).filter(function (m) { return m.video_info; });
  if (!media.length) {
    var photos = (t.mediaDetails || []).filter(function (m) { return m.type === 'photo'; });
    if (!photos.length) throw new Error('X: this post has no video');
    var o = { title: (t.text || 'X post').slice(0, 80), uploader: (t.user && t.user.name) || '', thumb: photos[0].media_url_https, duration: 0, formats: [] };
    photos.forEach(function (p, i) { o.formats.push({ id: 'p' + i, kind: 'muxed', label: 'Photo ' + (i + 1), detail: 'Original', ext: 'jpg', size: 0, url: p.media_url_https + (p.media_url_https.indexOf('?') < 0 ? '?name=orig' : ''), headers: {} }); });
    return o;
  }
  var first = media[0];
  var out = { title: (t.text || 'X video').replace(/https:\/\/t\.co\/\w+/g, '').trim().slice(0, 80) || 'X video', uploader: (t.user && t.user.name) || '',
    thumb: first.media_url_https, duration: Math.round(((first.video_info.duration_millis) || 0) / 1000), formats: [] };
  // One post can hold several videos or GIFs: offer every one, not only the first.
  media.forEach(function (md, mi) {
    var pre = media.length > 1 ? ('Video ' + (mi + 1) + ' \u00b7 ') : '';
    md.video_info.variants.filter(function (v) { return v.content_type === 'video/mp4'; }).sort(function (a, b) { return (b.bitrate || 0) - (a.bitrate || 0); }).forEach(function (v, vi) {
      var hm = v.url.match(/\/(\d+)x(\d+)\//);
      var hh = hm ? Math.min(hm[1], hm[2]) : 0;
      out.formats.push({ id: 'x' + (mi + 1) + '_' + (v.bitrate || vi), kind: 'muxed', label: pre + (hh ? (hh + 'p') : 'MP4'), detail: 'MP4', ext: 'mp4', height: hh, size: 0, url: v.url, headers: {} });
    });
  });
  if (!out.formats.length) throw new Error('X: no MP4 variants found');
  return out;
}

// Public mirror of the post data, no account and no key: api.fxtwitter.com/status/<id>.
async function twitterMirror(id) {
  var r = await http({ url: 'https://api.fxtwitter.com/status/' + id, headers: { 'User-Agent': UA_DESK, 'Accept': 'application/json' } });
  if (r.status === 404) throw new Error('X: the post is not public or not available (HTTP 404)');
  if (r.status !== 200) throw new Error('X: the post is not public or not available (HTTP ' + r.status + ')');
  var d = null;
  try { d = JSON.parse(r.text); } catch (e) { throw new Error('X: could not read the post'); }
  var t = (d && d.tweet) || {};
  var md = t.media || {};
  var vids = md.videos || [];
  if (!vids.length) {
    var photos = md.photos || [];
    if (!photos.length) throw new Error('X: this post has no video');
    var po = { title: (t.text || 'X post').slice(0, 80), uploader: (t.author && t.author.name) || '', thumb: (photos[0].url || photos[0].media_url_https) || '', duration: 0, formats: [] };
    photos.forEach(function (p, i) {
      var u = p.url || p.media_url_https || '';
      if (!u) return;
      po.formats.push({ id: 'p' + i, kind: 'muxed', label: 'Photo ' + (i + 1), detail: 'Original', ext: 'jpg', size: 0, url: u + (u.indexOf('?') < 0 ? '?name=orig' : ''), headers: {} });
    });
    return po;
  }
  var out = { title: (t.text || 'X video').replace(/https:\/\/t\.co\/\w+/g, '').trim().slice(0, 80) || 'X video',
    uploader: (t.author && t.author.name) || '', thumb: vids[0].thumbnail_url || '', duration: Math.round(vids[0].duration || 0), formats: [] };
  var seen = {};
  vids.forEach(function (v, vi) {
    var pre = vids.length > 1 ? ('Video ' + (vi + 1) + ' \u00b7 ') : '';
    var vars = (v.variants || []).filter(function (x) { return (x.content_type || '') === 'video/mp4' && x.url; })
      .sort(function (a, b) { return (b.bitrate || 0) - (a.bitrate || 0); });
    vars.forEach(function (x, xi) {
      if (seen[x.url]) return; seen[x.url] = 1;
      var hm = x.url.match(/\/(\d+)x(\d+)\//);
      var hh = hm ? Math.min(parseInt(hm[1], 10), parseInt(hm[2], 10)) : Math.min(v.width || 0, v.height || 0);
      out.formats.push({ id: 'xm' + (vi + 1) + '_' + (x.bitrate || xi), kind: 'muxed', label: pre + (hh ? (hh + 'p') : 'MP4'), detail: 'MP4', ext: 'mp4', height: hh || 0, size: 0, url: x.url, headers: {} });
    });
  });
  if (!out.formats.length) throw new Error('X: no MP4 variants found');
  return out;
}

// Read size and real resolution of an MP4 URL with one small ranged request (size from Content-Range, size of picture from the tkhd box).
async function probeMp4(url, headers) {
  try {
    var r = await http({ url: url, timeout: 7, headers: Object.assign({ Range: 'bytes=0-98303' }, headers || {}) });
    var out = { size: 0, w: 0, h: 0 };
    var cr = r.headers && (r.headers['Content-Range'] || r.headers['content-range']);
    var m = cr && String(cr).match(/\/(\d+)\s*$/);
    if (m) out.size = parseInt(m[1], 10);
    else if (r.status === 200 && r.headers) { var cl = r.headers['Content-Length'] || r.headers['content-length']; if (cl) out.size = parseInt(cl, 10) || 0; }
    var t = r.text || '', i = -1;
    while ((i = t.indexOf('tkhd', i + 1)) >= 0) {
      var v = t.charCodeAt(i + 4) & 255, off = i + 4 + (v === 1 ? 88 : 76);
      var w = ((t.charCodeAt(off) & 255) << 8) | (t.charCodeAt(off + 1) & 255), hh = ((t.charCodeAt(off + 4) & 255) << 8) | (t.charCodeAt(off + 5) & 255);
      if (w > 0 && hh > 0 && w < 10000 && hh < 10000) { out.w = w; out.h = hh; break; }
    }
    return out;
  } catch (e) { return { size: 0, w: 0, h: 0 }; }
}
// Fill in size and a label that matches the real picture size. Never calls something HD that is not.
async function fillSizes(formats) {
  await Promise.all(formats.map(async function (f) {
    if (f.audio && f.audio.url && !f.size) {
      var pv = await probeMp4(f.url, f.headers), pa = await probeMp4(f.audio.url, f.audio.headers || f.headers);
      if (pv.size && pa.size) { f.size = pv.size + pa.size; f.audio.size = pa.size; if (pv.w && pv.h) f.detail = (f.detail || 'MP4') + ' \u00b7 ' + pv.w + '\u00d7' + pv.h; }
      return;
    }
    if (f.size || f.audio || f.kind === 'audio' || f.ext !== 'mp4' || !f.url) return;
    var p = await probeMp4(f.url, f.headers);
    if (p.size) f.size = p.size;
    if (p.w && p.h) {
      var q = Math.min(p.w, p.h);
      f.height = q; f.dims = p.w + 'x' + p.h;
      f.detail = (f.detail || 'MP4') + ' \u00b7 ' + p.w + '\u00d7' + p.h;
      f.label = q + 'p';
    }
  }));
  var seenL = {};
  formats.forEach(function (f) { if (f.kind !== 'audio') { var k = f.label; if (seenL[k]) f.label = k + ' (' + (f.id || '') + ')'; seenL[k] = 1; } });
}

// ---------- Facebook ----------
// Links the Facebook app hands out (share, fb.watch, l.php) and the flx/warn interstitial hide the
// real address, and a walled page answers 200 with a login form instead of the video. Both are
// resolved first, so a share link on a public video is never reported as private.
var FB_CRAWLER_UA = 'facebookexternalhit/1.1 (+http://www.facebook.com/externalhit_uatext.php)';
function fbNorm(url) {
  var u = String(url || '').trim();
  u = u.replace(/^https?:\/\/(www\.|m\.|web\.|mbasic\.)?(facebook|fb)\.com/i, 'https://www.facebook.com');
  u = u.replace(/([?&])(mibextid|ref|refsrc|sfnsn|rdid|share_url|fs|t)=[^&]*/g, '$1');
  return u.replace(/\?&/, '?').replace(/[?&]+$/, '').replace(/&{2,}/g, '&');
}
function fbVid(u) {
  return (u.match(/\/reel\/(\d+)/) || u.match(/\/videos\/(?:[^\/]+\/)?(\d+)/) || u.match(/[?&]v=(\d+)/) || u.match(/\/watch\/?\?.*?v=(\d+)/) || [])[1] || null;
}
// /flx/warn?u=... and /l.php?u=... carry the real address in u=
function fbUnwrap(u) {
  if (!/\/flx\/warn|\/l\.php|\/r\.php/.test(u)) return null;
  var m = u.match(/[?&]u=([^&]+)/);
  if (!m) return null;
  try { return decodeURIComponent(m[1]); } catch (e) { return m[1]; }
}
function fbVidFromHtml(h) {
  h = String(h || '');
  var pats = [/"video_id"\s*:\s*"(\d+)"/, /"videoId"\s*:\s*"(\d+)"/, /"reel_id"\s*:\s*"(\d+)"/,
              /<meta[^>]+property="og:url"[^>]+content="[^"]*\/videos\/(?:[^\/"]+\/)?(\d+)/,
              /<meta[^>]+property="og:url"[^>]+content="[^"]*\/reel\/(\d+)/];
  for (var i = 0; i < pats.length; i++) { var m = h.match(pats[i]); if (m) return m[1]; }
  return null;
}
function fbWall(h) {
  h = String(h || '');
  return /id="login_form"/.test(h) || /id="loginbutton"/.test(h) || /"login_form"\s*:/.test(h) ||
         /\/login\/\?next=/.test(h) || /checkpoint\/block/i.test(h) || /You must log in to continue/i.test(h);
}
function fbOgVideo(h) {
  h = String(h || '');
  var m = h.match(/<meta[^>]+property="og:video(?::secure_url|:url)?"[^>]*?content="([^"]+)"/) ||
          h.match(/<meta[^>]+content="([^"]+)"[^>]*?property="og:video(?::secure_url|:url)?"/);
  return m ? fixEsc(m[1]) : null;
}
function fbH(ua) { return { 'User-Agent': ua, 'Accept-Language': 'en-US,en;q=0.9' }; }
async function fbGet(u, ua) {
  try { var r = await http({ url: u, headers: fbH(ua) }); return { url: r.url || u, text: r.text || '', status: r.status }; }
  catch (e) { return { url: u, text: '', status: 0 }; }
}
async function facebook(url) {
  var u = fbNorm(url), log = [], walled = false;
  // 1. Resolve share links, fb.watch, l.php and the flx/warn interstitial to a real address.
  for (var hop = 0; hop < 3; hop++) {
    var w = fbUnwrap(u);
    if (w) { u = fbNorm(w); log.push('unwrapped'); continue; }
    if (fbVid(u) && !/\/share\//.test(u)) break;
    var r0 = await fbGet(u, UA_DESK);
    if (fbWall(r0.text)) walled = true;
    var next = fbNorm(r0.url || u);
    if (fbVid(next)) { u = next; log.push('resolved'); break; }
    var id = fbVidFromHtml(r0.text);
    if (id) { u = 'https://www.facebook.com/videos/' + id + '/'; log.push('id from page'); break; }
    if (next !== u) { u = next; log.push('redirect'); continue; }
    break;
  }
  var vid = fbVid(u);
  var tries = [{ url: u, ua: UA_DESK }, { url: u.replace('www.facebook.com', 'm.facebook.com'), ua: UA_IOS }];
  if (vid) {
    tries.push({ url: 'https://www.facebook.com/watch/?v=' + vid, ua: UA_DESK });
    tries.push({ url: 'https://m.facebook.com/watch/?v=' + vid, ua: UA_IOS });
    tries.push({ url: 'https://www.facebook.com/video/embed?video_id=' + vid, ua: UA_DESK });
    tries.push({ url: 'https://mbasic.facebook.com/video.php?v=' + vid, ua: UA_IOS });
  }
  tries.push({ url: 'https://www.facebook.com/plugins/video.php?show_text=false&href=' + encodeURIComponent(u), ua: UA_DESK });
  var hd = null, sd = null, html = '', dashV = [], dashA = null, sdCrawl = false;
  for (var i = 0; i < tries.length && !(hd && dashA); i++) {
    var r1 = await fbGet(tries[i].url, tries[i].ua);
    var h1 = r1.text || '';
    if (!h1) { log.push('x'); continue; }
    if (fbWall(h1)) walled = true;
    var g = fbCollect(h1);
    log.push((g.hd ? 'H' : '-') + (g.sd ? 'S' : '-') + (g.v.length ? 'D' : '-') + (g.a ? 'A' : '-'));
    if (g.hd && !hd) hd = g.hd;
    if (g.sd && !sd) sd = g.sd;
    if (g.v.length > dashV.length) dashV = g.v;
    if (g.a && !dashA) dashA = g.a;
    if (!sd && !hd) { var ogv = fbOgVideo(h1); if (ogv) sd = ogv; }
    if (!html || (/og:title/.test(h1) && !/og:title/.test(html))) html = h1;
  }
  // 2. Last resort when the page is walled or the video has embedding turned off: the crawler user
  //    agent still gets og:video for content Facebook serves to link previews.
  if (!hd && !sd && !dashV.length) {
    var targets = [u];
    if (vid) targets.push('https://www.facebook.com/watch/?v=' + vid);
    for (var t = 0; t < targets.length && !sd; t++) {
      var rc = await fbGet(targets[t], FB_CRAWLER_UA);
      if (!rc.text) continue;
      var ogc = fbOgVideo(rc.text);
      if (ogc && /fbcdn|\.mp4|\.webm/.test(ogc)) { sd = ogc; sdCrawl = true; log.push('crawler'); }
      else if (fbWall(rc.text)) walled = true;
      if (!html) html = rc.text;
    }
  }
  if (!hd && !sd && !dashV.length) {
    var trail = log.join(',');
    trail = /[A-Za-z]{2,}/.test(trail) ? (' [' + trail + ']') : '';   // only when a step actually did something
    if (walled) throw new Error('FB_NEEDS_LOGIN: Facebook asked for a login for this video. It is not private, but Facebook will not show it without a signed-in session.' + trail);
    throw new Error('Facebook: no public video was found at this link. Private videos, or ones needing login, are not supported.' + trail);
  }
  var t = html.match(/<meta property="og:title" content="([^"]*)"/);
  var th = html.match(/<meta property="og:image" content="([^"]+)"/);
  var out = { title: t ? decodeEnt(fixEsc(t[1])) : 'Facebook video', uploader: '', thumb: th ? fixEsc(th[1]) : '', duration: 0, formats: [] };
  var h = { 'User-Agent': UA_DESK, 'Referer': 'https://www.facebook.com/' };
  var haveH = {};
  if (dashA) dashV.forEach(function (v) {
    if (haveH[v.h]) return; haveH[v.h] = 1;
    out.formats.push({ id: 'fd' + v.h, kind: 'video', label: v.h + 'p', detail: 'MP4 (video + audio)', ext: 'mp4', height: v.h, size: 0, url: v.url, headers: h, audio: { url: dashA, size: 0, headers: h } });
  });
  var topH = 0; dashV.forEach(function (v) { if (v.h > topH) topH = v.h; });
  if (hd && !(topH >= 720 && dashA)) out.formats.push({ id: 'fhd', kind: 'muxed', label: 'HD', detail: 'MP4', ext: 'mp4', size: 0, url: hd, headers: h });
  var hC = { 'User-Agent': FB_CRAWLER_UA, 'Referer': 'https://www.facebook.com/' };
  if (sd && sd !== hd) out.formats.push({ id: 'fsd', kind: 'muxed', label: 'SD', detail: 'MP4', ext: 'mp4', size: 0, url: sd, headers: sdCrawl ? hC : h });
  if (!sd && !hd && !dashA) { var best = dashV.slice().sort(function (x, y) { return y.h - x.h; })[0]; out.formats.push({ id: 'fd', kind: 'muxed', label: best.h + 'p', detail: 'MP4 (no sound)', ext: 'mp4', size: 0, url: best.url, headers: h }); }
  var audSrc = sd || hd || (dashV[0] && dashV[0].url);
  if (dashA) out.formats.push({ id: 'faud', kind: 'audio', label: 'Audio', detail: 'M4A', ext: 'm4a', size: 0, url: dashA, headers: h });
  else if (audSrc) out.formats.push({ id: 'faud', kind: 'audio', label: 'Audio', detail: 'M4A (taken from the video)', ext: 'm4a', size: 0, url: audSrc, headers: (sdCrawl && audSrc === sd) ? hC : h, extractAudio: true });
  await fillSizes(out.formats);
  var aud = out.formats.filter(function (f) { return f.kind === 'audio'; })[0];
  if (aud && aud.extractAudio) { var src = out.formats.filter(function (f) { return f.url === aud.url && f.kind !== 'audio'; })[0]; if (src && src.size) aud.size = Math.round(src.size * 0.12); }
  out.sources = log.join(',');
  return out;
}
function fbCollect(html) {
  var res = { hd: null, sd: null, v: [], a: null };
  res.hd = fbGrab(html, ['browser_native_hd_url', 'playable_url_quality_hd', 'hd_src', 'hd_src_no_ratelimit']);
  res.sd = fbGrab(html, ['browser_native_sd_url', 'playable_url', 'sd_src', 'sd_src_no_ratelimit']);
  var re = /"progressive_url"\s*:\s*"([^"]+)"[^{}]*?(?:\{[^{}]*?"quality"\s*:\s*"(HD|SD)")/g, m;
  while ((m = re.exec(html))) { if (m[2] === 'HD' && !res.hd) res.hd = fixEsc(m[1]); if (m[2] === 'SD' && !res.sd) res.sd = fixEsc(m[1]); }
  // DASH representations in JSON: look around each base_url
  var re2 = /"base_url"\s*:\s*"([^"]+)"/g, seen = {}, bestA = null;
  while ((m = re2.exec(html))) {
    var u = fixEsc(m[1]); if (seen[u]) continue; seen[u] = 1;
    var ws = html.lastIndexOf('{', m.index), we = html.indexOf('}', m.index);
    var w = html.slice(ws < 0 ? Math.max(0, m.index - 600) : ws, we < 0 ? m.index + 600 : we);
    var mime = (w.match(/"mime_type"\s*:\s*"([^"]+)"/) || [])[1] || '';
    var codecs = (w.match(/"codecs"\s*:\s*"([^"]+)"/) || [])[1] || '';
    var hh = parseInt((w.match(/"height"\s*:\s*(\d+)/) || [])[1] || '0', 10);
    var bw = parseInt((w.match(/"bandwidth"\s*:\s*(\d+)/) || [])[1] || '0', 10);
    if (!mime && /\.mp4/.test(u) && !hh) continue;
    if (mime.indexOf('audio') === 0 || (!hh && /mp4a/.test(codecs))) { if (!bestA || bw > bestA.bw) bestA = { url: u, bw: bw }; }
    else if (mime.indexOf('video') === 0 && hh && (!codecs || codecs.indexOf('avc1') === 0)) res.v.push({ url: u, h: hh, bw: bw });
  }
  // DASH manifest XML (escaped inside JSON)
  var mm = html.match(/"dash_manifest"\s*:\s*"((?:[^"\\]|\\.)*)"/);
  if (mm && !res.v.length) {
    var xml = fixEsc(mm[1]).replace(/\\\//g, '/');
    var re3 = /<Representation\b([^>]*)>[\s\S]*?<BaseURL>([^<]+)<\/BaseURL>/g;
    while ((m = re3.exec(xml))) {
      var at = m[1], url = decodeEnt(m[2]);
      var mt = (at.match(/mimeType="([^"]+)"/) || [])[1] || '', cd = (at.match(/codecs="([^"]+)"/) || [])[1] || '';
      var h3 = parseInt((at.match(/height="(\d+)"/) || [])[1] || '0', 10), b3 = parseInt((at.match(/bandwidth="(\d+)"/) || [])[1] || '0', 10);
      if (/audio/.test(mt) || /^mp4a/.test(cd)) { if (!bestA || b3 > bestA.bw) bestA = { url: url, bw: b3 }; }
      else if (h3 && (!cd || cd.indexOf('avc1') === 0)) res.v.push({ url: url, h: h3, bw: b3 });
    }
  }
  res.v.sort(function (x, y) { return y.h - x.h || y.bw - x.bw; });
  res.a = bestA ? bestA.url : null;
  return res;
}
function fbGrab(html, keys) {
  for (var i = 0; i < keys.length; i++) {
    var m = html.match(new RegExp('"' + keys[i] + '"\\s*:\\s*"([^"]+)"'));
    if (m) return fixEsc(m[1]);
  }
  return null;
}
function decodeEnt(s) {
  return s.replace(/&#x([0-9a-f]+);/gi, function (m, h) { return String.fromCharCode(parseInt(h, 16)); }).replace(/&#(\d+);/g, function (m, d) { return String.fromCharCode(parseInt(d, 10)); })
          .replace(/&quot;/g, '"').replace(/&apos;/g, "'").replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&amp;/g, '&');
}

// ---------- Instagram ----------
function igCode(u) { var m = u.match(/instagram\.com\/(?:[A-Za-z0-9_.]+\/)?(?:p|reel|reels|tv)\/([A-Za-z0-9_-]+)/); return m ? m[1] : null; }
function igClean(u) { return String(u || '').replace(/\\u0026/g, '&').replace(/\\+\//g, '/').replace(/&amp;/g, '&').replace(/\\/g, '').trim(); }
// The three answers Instagram gives that are not a missing video, so they get their own messages.
function igPrivate(h) { return /This account is private/i.test(h) || /"is_private"\s*:\s*true/.test(h) || /Restricted profile/i.test(h); }
function igWall(h) {
  return /loginForm|LoginAndSignupPage/i.test(h) || /"require_login"\s*:\s*true/.test(h) ||
         /\/accounts\/login\/?(\?next=)?/.test(h) || /Please log in to continue/i.test(h) || /You must log in/i.test(h);
}
function igGone(h) { return /may be broken, or the post may have been removed|Sorry, this page isn't available|The link you followed may be broken/i.test(String(h || '')); }
// The embed page carries the post's own JSON in contextJSON, including a copyright/music flag.
function igContext(h) {
  var m = String(h || '').match(/"contextJSON"\s*:\s*"((?:[^"\\]|\\.)*)"/);
  if (!m) return null;
  try { return JSON.parse(JSON.parse('"' + m[1] + '"')); } catch (e) { return null; }
}
// Instagram gates some posts (sensitive or age-restricted) to signed-in viewers and answers the
// signed-out request with the same "Please wait" text it uses for throttling, so the two are told
// apart by what the rest of the site does at that moment, not by that text alone.
function igSensitive(h) {
  return /"sensitive"\s*:\s*true|age_restricted|"is_age_gated"\s*:\s*true|sensitive content|restricted content/i.test(String(h || ''));
}
function igRate(status, h) {
  return status === 429 || /Please wait a few minutes before you try again/i.test(h) || /"message"\s*:\s*"Please wait/i.test(h) || /rate.?limit/i.test(h);
}
var IG_SEEDED = false, IG_SEED_OK = false;
// Instagram sets csrftoken and mid on the home page, and the embed endpoints behave better with them.
// It also shows whether this connection is being throttled as a whole or only this one post is refused.
async function igSeed(force) {
  if (IG_SEEDED && !force) return;
  IG_SEEDED = true;
  try {
    var r = await http({ url: 'https://www.instagram.com/', timeout: 8, headers: { 'User-Agent': UA_IOS, 'Accept-Language': 'en-US,en;q=0.9' } });
    var t = (r && r.text) || '';
    IG_SEED_OK = !!r && r.status === 200 && t.length > 20000 && !igRate(r.status, t);
  } catch (e) { IG_SEED_OK = false; }
}
async function instagram(url) {
  var code = igCode(url);
  if (!code) throw new Error('Instagram: paste a link to a post or reel');
  await igSeed();
  var eu = ['https://www.instagram.com/p/' + code + '/embed/captioned/', 'https://www.instagram.com/reel/' + code + '/embed/captioned/', 'https://www.instagram.com/p/' + code + '/embed/'];
  var html = '', vu = null, priv = false, wall = false, rate = false, net = 0, tries = 0, gone = false, withheld = false, rendered = false, sens = false, restricted = false;
  for (var attempt = 0; attempt < 3 && !vu; attempt++) {
    if (attempt) { await flowSleep(700 * attempt * attempt); await igSeed(true); }
    for (var q = 0; q < eu.length && !vu; q++) {
      tries++;
      var r = null;
      try { r = await http({ url: eu[q], headers: { 'User-Agent': UA_IOS, 'Accept-Language': 'en-US,en;q=0.9' } }); } catch (e) { net++; continue; }
      html = r.text || '';
      if (igPrivate(html)) priv = true;
      if (igWall(html)) wall = true;
      if (igSensitive(html)) sens = true;
      if (igRate(r.status, html)) { rate = true; break; }   // the other shapes will be throttled too: come back later
      if (igGone(html)) gone = true;
      if (/EmbeddedMediaImage|class="Caption"|"shortcode_media"\s*:\s*\{/.test(html)) rendered = true;
      var flat = html.replace(/\\+\//g, '/').replace(/\\+"/g, '"').replace(/\\u0026/g, '&');
      var g = flat.match(/"video_url"\s*:\s*"(https:[^"]+)"/) || flat.match(/"video_versions"\s*:\s*\[\s*\{[^\]]*?"url"\s*:\s*"(https:[^"]+)"/);
      if (g) { vu = g[1]; break; }
      if (q < eu.length - 1 && !/video/.test(flat)) continue;
    }
    if (!vu && !rate && !net) break;   // nothing was throttled or broken: trying again would give the same page
  }
  var m;
  if (!vu) { m = html.match(/"video_url"\s*:\s*"([^"]+)"/); if (m) vu = fixEsc(m[1]); }
  if (!vu) { m = html.match(/<video[^>]+src="([^"]+)"/); if (m) vu = fixEsc(m[1]); }
  var th = html.match(/"display_url"\s*:\s*"([^"]+)"/) || html.match(/class="EmbeddedMediaImage"[^>]+src="([^"]+)"/);
  var cap = html.match(/class="Caption"[\s\S]*?<\/a>([\s\S]*?)<div/);
  var title = cap ? cap[1].replace(/<[^>]+>/g, ' ').replace(/\s+/g, ' ').trim().slice(0, 80) : '';
  var ctx = igContext(html), sm = (ctx && ctx.gql_data && ctx.gql_data.shortcode_media) || null;
  if (!vu && sm) { vu = sm.video_url || null; if (!title && sm.edge_media_to_caption && sm.edge_media_to_caption.edges[0]) title = sm.edge_media_to_caption.edges[0].node.text.slice(0, 80); }
  // Nothing in the embeds. The post page sometimes carries the media the embed withholds, so read it once.
  if (!vu) {
    var rp = null;
    try { rp = await http({ url: 'https://www.instagram.com/reel/' + code + '/', headers: { 'User-Agent': UA_IOS, 'Accept-Language': 'en-US,en;q=0.9' } }); } catch (e) { rp = null; }
    if (rp) {
      var hp = rp.text || '';
      if (igPrivate(hp)) priv = true;
      if (igWall(hp)) wall = true;
      if (igSensitive(hp)) sens = true;
      if (igRate(rp.status, hp)) rate = true;
      if (igGone(hp)) gone = true;
      if (!html || hp.length > html.length) html = hp;
      var flatp = hp.replace(/\\+\//g, '/').replace(/\\+"/g, '"').replace(/\\u0026/g, '&');
      var gp = flatp.match(/"video_url"\s*:\s*"(https:[^"]+)"/) || flatp.match(/"video_versions"\s*:\s*\[\s*\{[^\]]*?"url"\s*:\s*"(https:[^"]+)"/) ||
               flatp.match(/"playable_url"\s*:\s*"(https:[^"]+)"/) || hp.match(/<meta[^>]+property="og:video(?::secure_url)?"[^>]+content="([^"]+)"/);
      if (gp) vu = gp[1];
      if (!vu) { var ctx2 = igContext(hp); if (ctx2 && ctx2.gql_data && ctx2.gql_data.shortcode_media) sm = ctx2.gql_data.shortcode_media; }
      // The post page names the post and shows its picture, so it exists: the embed was refusing, not a dead link.
      var pageAlive = /<meta property="og:title"|"media_id"\s*:/.test(hp) && !igGone(hp);
      if (pageAlive) gone = false;
      var thp = html.match(/"display_url"\s*:\s*"([^"]+)"/) || html.match(/class="EmbeddedMediaImage"[^>]+src="([^"]+)"/);
      if (thp && !th) th = thp;
    }
  }
  // Same "Please wait" answer, two different causes: if Instagram is serving the rest of the site
  // normally, this post is gated, not the connection throttled.
  var pageRate = rp ? igRate(rp.status, hp) : false;
  if (!vu && (sens || (rate && IG_SEED_OK && rp && !pageRate))) { restricted = true; rate = false; }
  // A public post whose media Instagram itself withholds: the JSON still names it as a video, but no file.
  if (!vu && (/"copyright_blocked"\s*:\s*true/.test(html) || (sm && sm.is_video && !sm.video_url) || (pageAlive && !rendered))) withheld = true;
  if (!vu) {
    var igTrail = ' [' + [priv ? 'private' : '', wall ? 'wall' : '', restricted ? 'restricted' : '', rate ? 'rate-limit' : '', gone ? 'not-found' : '', withheld ? 'media-withheld' : '', tries + ' tries'].filter(function (x) { return x; }).join(',') + ']';
    if (priv) throw new Error('Instagram: no public video was found. Private accounts, or posts that need login, are not supported.' + igTrail);
    if (wall) throw new Error('IG_NEEDS_LOGIN: Instagram asked for a login for this post. It is not private, but Instagram will not show it without a signed-in session.' + igTrail);
    if (restricted) throw new Error('IG_RESTRICTED: Instagram only shows this post to signed-in viewers. It looks restricted or age-gated, so it is not a rate limit and waiting will not help.' + igTrail);
    if (rate) throw new Error('IG_RATE_LIMIT: Instagram is limiting requests from this connection. Waiting a minute and trying again usually works.' + igTrail);
    if (gone) throw new Error('IG_NOT_FOUND: Instagram says this post does not exist. The link may be wrong, or the post was deleted.' + igTrail);
    if (withheld) throw new Error('IG_MEDIA_BLOCKED: this post is public, but Instagram is not giving the app a video file for it. Some posts are like this, often over music or copyright. Nothing to download.' + igTrail);
    throw new Error('Instagram: no public video was found. Private accounts, or posts that need login, are not supported.' + igTrail);
  }
  vu = igClean(vu);
  if (!/^https?:\/\/[^\/\s]+\//.test(vu)) throw new Error('Instagram: could not read the video address. Try again later.');
  var h = { 'User-Agent': UA_IOS, 'Referer': 'https://www.instagram.com/' };
  var res = { title: decodeEnt(title || ('Instagram ' + code)), uploader: '', thumb: th ? igClean(fixEsc(th[1])) : '', duration: 0,
    formats: [{ id: 'ig', kind: 'muxed', label: 'Video', detail: 'MP4', ext: 'mp4', size: 0, url: vu, headers: h }] };
  await fillSizes(res.formats);
  res.note = 'Instagram gives one video quality for public posts.';
  return res;
}

// ---------- TikTok ----------
// TikTok's bot mitigation answers with an empty body and an x-tt-system-error header. A visit to the
// home page first gives the session its cookies, which avoids most of those answers.
var TT_SEEDED = false;
var TT_H = { 'User-Agent': UA_DESK, 'Accept-Language': 'en-US,en;q=0.9' };
async function ttSeed(force) {
  if (TT_SEEDED && !force) return;
  TT_SEEDED = true;
  try { await http({ url: 'https://www.tiktok.com/', timeout: 8, headers: TT_H }); } catch (e) { }
}
function ttHeader(h, name) {
  if (!h) return '';
  for (var k in h) if (String(k).toLowerCase() === name) return String(h[k]);
  return '';
}
function ttBlocked(r) {
  var sys = ttHeader(r.headers, 'x-tt-system-error');
  if (sys && sys !== '0') return true;
  if (r.status === 403 || r.status === 429) return true;
  var t = r.text || '';
  if (!t) return true;
  if (t.length < 1024 && !/__UNIVERSAL_DATA_FOR_REHYDRATION__|SIGI_STATE/.test(t)) return true;
  return false;
}
function ttGone(h) { return /Couldn't find this account|Video currently unavailable|This video is unavailable|"statusCode":10204|Sorry, we couldn't find this page/i.test(h); }
async function tiktok(url) {
  await ttSeed();
  var html = '', mm = null, blocked = 0, soft = 0, tries = 0, gone = false;
  for (var a = 0; a < 3 && !mm; a++) {
    if (a) { await flowSleep(600 * a * a); await ttSeed(true); }
    var r = null;
    tries++;
    try { r = await http({ url: url, headers: TT_H }); } catch (e) { blocked++; continue; }
    html = r.text || '';
    var m1 = html.match(/<script id="__UNIVERSAL_DATA_FOR_REHYDRATION__"[^>]*>([\s\S]*?)<\/script>/);
    if (!m1) m1 = html.match(/<script id="SIGI_STATE"[^>]*>([\s\S]*?)<\/script>/);
    if (m1) { mm = m1; break; }
    if (ttGone(html)) { gone = true; break; }
    if (ttBlocked(r)) { blocked++; continue; }
    soft++;
  }
  if (!mm) {
    if (gone) throw new Error('TikTok: this video is not available publicly.');
    if (blocked) throw new Error('TT_BLOCKED: TikTok blocked the request (bot check) after ' + tries + ' tries. Waiting a minute, or switching to mobile data, usually works.');
    if (soft) throw new Error('TikTok: could not read the page after ' + tries + ' tries. Try again, or open the video and copy its link again.');
    throw new Error('TikTok: could not read the page. Try again, or open the video and copy its link again.');
  }
  var data = JSON.parse(mm[1]);
  var item = null;
  var scope = data['__DEFAULT_SCOPE__'];
  if (scope && scope['webapp.video-detail']) item = scope['webapp.video-detail'].itemInfo && scope['webapp.video-detail'].itemInfo.itemStruct;
  if (!item && data.ItemModule) { var k = Object.keys(data.ItemModule)[0]; item = data.ItemModule[k]; }
  if (!item || !item.video) throw new Error('TikTok: this video is not available publicly.');
  var v = item.video;
  var h = { 'User-Agent': UA_DESK, 'Referer': 'https://www.tiktok.com/' };
  var out = { title: decodeEnt(item.desc || 'TikTok video').slice(0, 80), uploader: (item.author && (item.author.nickname || item.author)) || '', thumb: v.cover || v.originCover || '', duration: v.duration || 0, formats: [] };
  var seen = {}, list = [];
  (v.bitrateInfo || []).forEach(function (b) {
    var u = b.PlayAddr && b.PlayAddr.UrlList && b.PlayAddr.UrlList[0];
    if (!u) return;
    var codec = (b.CodecType || '').indexOf('h265') >= 0 || (b.CodecType || '').indexOf('hvc') >= 0 ? 'H.265' : 'H.264';
    var ht = parseInt(b.PlayAddr.Height || 0, 10), wd = parseInt(b.PlayAddr.Width || 0, 10);
    var p = Math.min(ht || v.height || 0, wd || v.width || 9999) || 0;
    var key = p + codec; if (seen[key]) return; seen[key] = 1;
    list.push({ p: p, codec: codec, u: u, size: parseInt(b.PlayAddr.DataSize || '0', 10) });
  });
  list.sort(function (x, y) { return y.p - x.p || (x.codec === 'H.264' ? -1 : 1); });
  var used = {};
  list.forEach(function (x) {
    used[x.u] = 1;
    out.formats.push({ id: 't' + x.p + x.codec, kind: 'muxed', label: x.p ? x.p + 'p' : 'Video', detail: 'MP4 · ' + x.codec + (x.codec === 'H.264' ? ' (most compatible)' : ''), ext: 'mp4', height: x.p, size: x.size, url: x.u, headers: h });
  });
  if (v.playAddr && !used[v.playAddr]) { used[v.playAddr] = 1; out.formats.push({ id: 'tplay', kind: 'muxed', label: 'Standard', detail: 'MP4 · no watermark (if the site offers it)', ext: 'mp4', size: 0, url: v.playAddr, headers: h }); }
  if (v.downloadAddr && !used[v.downloadAddr]) out.formats.push({ id: 'tdl', kind: 'muxed', label: 'Original', detail: 'MP4 · may include the TikTok watermark', ext: 'mp4', size: 0, url: v.downloadAddr, headers: h });
  if (item.music && item.music.playUrl) out.formats.push({ id: 'tmusic', kind: 'audio', label: 'Sound', detail: 'Original sound (M4A/MP3)', ext: (item.music.playUrl.indexOf('.mp3') > 0 ? 'mp3' : 'm4a'), size: 0, url: item.music.playUrl, headers: h });
  if (!out.formats.length) throw new Error('TikTok: no downloadable video found');
  return out;
}

async function resolveShort(url) {
  // follow short links (vm.tiktok.com, fb.watch, t.co style) to the final URL
  var r = await http({ url: url, headers: { 'User-Agent': UA_DESK } });
  return r.url || url;
}

async function flowExtract(url) {
  var host = (url.match(/^https?:\/\/([^\/?#]+)/i) || [])[1];
  if (!host) throw new Error('That does not look like a link.');
  host = host.toLowerCase();
  if (/(^|\.)youtube\.com$/.test(host) && /^https?:\/\/[^\/]+\/playlist\?/i.test(url) && /[?&]list=[A-Za-z0-9_-]+/.test(url)) return youtubePlaylist(url);
  if (/(^|\.)(youtube\.com|youtu\.be|youtube-nocookie\.com)$/.test(host)) return youtube(url);
  if (/(^|\.)(twitter\.com|x\.com|t\.co)$/.test(host)) { if (host === 't.co') url = await resolveShort(url); return twitter(url); }
  if (/(^|\.)(facebook\.com|fb\.watch|fb\.com)$/.test(host)) { if (host === 'fb.watch') url = await resolveShort(url); return facebook(url); }
  if (/(^|\.)instagram\.com$/.test(host)) return instagram(url);
  if (/(^|\.)tiktok\.com$/.test(host)) { if (/^(vm|vt)\./.test(host)) url = await resolveShort(url); return tiktok(url); }
  return null; // not a supported site: caller downloads the link directly
}
