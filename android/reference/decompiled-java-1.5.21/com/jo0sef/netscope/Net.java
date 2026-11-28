package com.jo0sef.netscope;
/* loaded from: classes.dex */
public class Net {
    static java.util.HashMap<java.lang.String, java.lang.String> oui;
    static final int[] PROBE_PORTS = {80, 443, 62078, 22, 53, 445, 139, 7000, 8008, 8009, 8080, 9100, 631, 554, 548, 5000};
    static final java.util.Map<java.lang.Integer, java.lang.String> PORT_NAMES = new java.util.LinkedHashMap();

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public interface Listener {
        void device(com.jo0sef.netscope.Net.Dev dev);

        void done(java.util.List<com.jo0sef.netscope.Net.Dev> list);

        void progress(float f);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class Dev {
        java.lang.String bonjour;
        java.lang.String host;
        long ip;
        boolean isNew;
        java.lang.String mac;
        boolean me;
        java.lang.String vendor;
        java.util.Set<java.lang.String> services = java.util.Collections.synchronizedSet(new java.util.HashSet());
        java.util.List<java.lang.Integer> ports = new java.util.ArrayList();
        double ping = -1.0d;

        Dev() {
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public java.lang.String ipStr() {
            return com.jo0sef.netscope.Net.ipString(this.ip);
        }

        boolean hasPort(int i) {
            return this.ports.contains(java.lang.Integer.valueOf(i));
        }

        boolean hasSvc(java.lang.String str) {
            synchronized (this.services) {
                for (java.lang.String str2 : this.services) {
                    if (str2.contains(str)) {
                        return true;
                    }
                }
                return false;
            }
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public boolean randomMac() {
            try {
                java.lang.String str = this.mac;
                if (str != null) {
                    return (java.lang.Integer.parseInt(str.substring(0, 2), 16) & 2) != 0;
                }
                return false;
            } catch (java.lang.Exception unused) {
                return false;
            }
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* JADX WARN: Code restructure failed: missing block: B:162:0x023b, code lost:
            if ((r0 & 255) != 254) goto L139;
         */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public java.lang.String kind() {
            /*
                Method dump skipped, instructions count: 686
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.jo0sef.netscope.Net.Dev.kind():java.lang.String");
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public java.lang.String icon() {
            java.lang.String kind = kind();
            return kind.equals("Router") ? "📡" : (kind.contains("iPad") || kind.contains("phone") || kind.contains("iPhone")) ? "📱" : (kind.equals("Mac") || kind.equals("Windows PC")) ? "💻" : (kind.contains("TV") || kind.contains("Cast")) ? "📺" : kind.contains("speaker") ? "🔊" : kind.equals("Printer") ? "🖨" : kind.contains("camera") ? "📷" : (kind.contains("Server") || kind.contains("NAS")) ? "🖥" : kind.contains("Apple") ? "" : "❓";
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public java.lang.String title(android.content.Context context) {
            android.content.SharedPreferences sharedPreferences = context.getSharedPreferences("p", 0);
            java.lang.String string = sharedPreferences.getString("nick_" + ipStr(), null);
            if (string == null || string.length() <= 0) {
                if (this.me) {
                    return com.jo0sef.netscope.I18n.t("This phone");
                }
                java.lang.String str = this.bonjour;
                if (str == null || str.length() <= 0) {
                    java.lang.String str2 = this.host;
                    return (str2 == null || str2.length() <= 0) ? (this.vendor == null || randomMac()) ? com.jo0sef.netscope.I18n.t(kind()) : this.vendor : this.host;
                }
                return this.bonjour;
            }
            return string;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.lang.String ipString(long j) {
        return ((j >> 24) & 255) + "." + ((j >> 16) & 255) + "." + ((j >> 8) & 255) + "." + (j & 255);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static long ipLong(java.lang.String str) {
        try {
            byte[] address = java.net.InetAddress.getByName(str).getAddress();
            return ((address[0] & 255) << 24) | ((address[1] & 255) << 16) | ((address[2] & 255) << 8) | (255 & address[3]);
        } catch (java.lang.Exception unused) {
            return 0L;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static long[] localNet() {
        try {
            java.util.Iterator it = java.util.Collections.list(java.net.NetworkInterface.getNetworkInterfaces()).iterator();
            long[] jArr = null;
            while (it.hasNext()) {
                java.net.NetworkInterface networkInterface = (java.net.NetworkInterface) it.next();
                if (networkInterface.isUp() && !networkInterface.isLoopback()) {
                    java.lang.String name = networkInterface.getName();
                    for (java.net.InterfaceAddress interfaceAddress : networkInterface.getInterfaceAddresses()) {
                        if ((interfaceAddress.getAddress() instanceof java.net.Inet4Address) && interfaceAddress.getAddress().isSiteLocalAddress()) {
                            long[] jArr2 = {ipLong(interfaceAddress.getAddress().getHostAddress()), interfaceAddress.getNetworkPrefixLength()};
                            if (!name.startsWith("wlan") && !name.startsWith("ap") && !name.startsWith("eth")) {
                                if (jArr == null && !name.startsWith("rmnet") && !name.startsWith("ccmni")) {
                                    jArr = jArr2;
                                }
                            }
                            return jArr2;
                        }
                    }
                    continue;
                }
            }
            return jArr;
        } catch (java.lang.Exception unused) {
            return null;
        }
    }

    static synchronized java.lang.String vendor(android.content.Context context, java.lang.String str) {
        synchronized (com.jo0sef.netscope.Net.class) {
            if (str != null) {
                if (str.length() >= 8) {
                    try {
                        if (oui == null) {
                            oui = new java.util.HashMap<>(50000);
                            java.io.BufferedReader bufferedReader = new java.io.BufferedReader(new java.io.InputStreamReader(context.getAssets().open("oui.txt"), "UTF-8"));
                            while (true) {
                                java.lang.String readLine = bufferedReader.readLine();
                                if (readLine == null) {
                                    break;
                                } else if (readLine.length() > 6) {
                                    oui.put(readLine.substring(0, 6), readLine.substring(6));
                                }
                            }
                            bufferedReader.close();
                        }
                        return oui.get(str.replace(":", "").toUpperCase(java.util.Locale.US).substring(0, 6));
                    } catch (java.lang.Exception unused) {
                        return null;
                    }
                }
            }
            return null;
        }
    }

    static java.util.Map<java.lang.Long, java.lang.String> readArp() {
        java.util.HashMap hashMap = new java.util.HashMap();
        try {
            java.io.BufferedReader bufferedReader = new java.io.BufferedReader(new java.io.FileReader("/proc/net/arp"));
            bufferedReader.readLine();
            while (true) {
                java.lang.String readLine = bufferedReader.readLine();
                if (readLine == null) {
                    break;
                }
                java.lang.String[] split = readLine.trim().split("\\s+");
                if (split.length >= 4 && !split[3].equals("00:00:00:00:00:00") && !split[2].equals("0x0")) {
                    hashMap.put(java.lang.Long.valueOf(ipLong(split[0])), split[3].toUpperCase(java.util.Locale.US));
                }
            }
            bufferedReader.close();
        } catch (java.lang.Exception unused) {
        }
        return hashMap;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static double ping(java.lang.String str, int i) {
        try {
            java.lang.Process start = new java.lang.ProcessBuilder("ping", "-c", "1", "-W", java.lang.String.valueOf(i), str).redirectErrorStream(true).start();
            java.io.BufferedReader bufferedReader = new java.io.BufferedReader(new java.io.InputStreamReader(start.getInputStream()));
            double d = -1.0d;
            while (true) {
                java.lang.String readLine = bufferedReader.readLine();
                if (readLine != null) {
                    int indexOf = readLine.indexOf("time=");
                    if (indexOf >= 0) {
                        try {
                            d = java.lang.Double.parseDouble(readLine.substring(indexOf + 5).trim().split(" ")[0]);
                        } catch (java.lang.Exception unused) {
                        }
                    }
                } else {
                    start.waitFor();
                    return d;
                }
            }
        } catch (java.lang.Exception unused2) {
            return -1.0d;
        }
    }

    static int tcp(long j, int i, int i2) {
        java.net.Socket socket = new java.net.Socket();
        int i3 = -1;
        try {
            try {
                try {
                    socket.connect(new java.net.InetSocketAddress(ipString(j), i), i2);
                    try {
                        socket.close();
                        return 1;
                    } catch (java.lang.Exception unused) {
                        return 1;
                    }
                } catch (java.lang.Exception unused2) {
                    return -1;
                }
            } catch (java.lang.Throwable th) {
                try {
                    socket.close();
                } catch (java.lang.Exception unused3) {
                }
                throw th;
            }
        } catch (java.net.ConnectException e) {
            java.lang.String valueOf = java.lang.String.valueOf(e.getMessage());
            i3 = (valueOf.contains("refused") || valueOf.contains("ECONNREFUSED")) ? 0 : 0;
            try {
                socket.close();
            } catch (java.lang.Exception unused4) {
            }
            return i3;
        } catch (java.lang.Exception unused5) {
            socket.close();
            return -1;
        }
    }

    static {
        java.lang.Object[] objArr = {21, "FTP", 22, "SSH", 23, "Telnet", 25, "SMTP", 53, "DNS", 80, "HTTP", 110, "POP3", 135, "MS-RPC", 139, "NetBIOS", 143, "IMAP", 443, "HTTPS", 445, "SMB", 515, "LPD", 548, "AFP", 554, "RTSP", 631, "IPP", 1883, "MQTT", 1900, "UPnP", 3000, "Dev", 3389, "RDP", 5000, "UPnP/NAS", 5900, "VNC", 7000, "AirPlay", 8000, "HTTP-alt", 8008, "Cast", 8009, "Cast", 8080, "HTTP-alt", 8443, "HTTPS-alt", 8888, "HTTP-alt", 9100, "Printer", 32400, "Plex", 62078, "iOS device"};
        for (int i = 0; i < 64; i += 2) {
            PORT_NAMES.put((java.lang.Integer) objArr[i], (java.lang.String) objArr[i + 1]);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static java.util.List<java.lang.Integer> portScan(final long j, java.util.Collection<java.lang.Integer> collection, final int i) {
        final java.util.List synchronizedList = java.util.Collections.synchronizedList(new java.util.ArrayList());
        java.util.concurrent.ExecutorService newFixedThreadPool = java.util.concurrent.Executors.newFixedThreadPool(24);
        for (java.lang.Integer num : collection) {
            final int intValue = num.intValue();
            newFixedThreadPool.submit(new java.lang.Runnable() { // from class: com.jo0sef.netscope.Net$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    com.jo0sef.netscope.Net.lambda$portScan$0(j, intValue, i, synchronizedList);
                }
            });
        }
        newFixedThreadPool.shutdown();
        try {
            newFixedThreadPool.awaitTermination(15L, java.util.concurrent.TimeUnit.SECONDS);
        } catch (java.lang.Exception unused) {
        }
        java.util.ArrayList arrayList = new java.util.ArrayList(synchronizedList);
        java.util.Collections.sort(arrayList);
        return arrayList;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$portScan$0(long j, int i, int i2, java.util.List list) {
        if (tcp(j, i, i2) == 1) {
            list.add(java.lang.Integer.valueOf(i));
        }
    }

    static java.lang.String dnsName(byte[] bArr, int i, int i2) {
        int i3;
        java.lang.StringBuilder sb = new java.lang.StringBuilder();
        int i4 = 0;
        while (i2 < i) {
            int i5 = i4 + 1;
            if (i4 >= 20 || (i3 = bArr[i2] & 255) == 0) {
                break;
            } else if ((i3 & 192) == 192) {
                int i6 = i2 + 1;
                if (i6 >= i) {
                    break;
                }
                i2 = (bArr[i6] & 255) | ((i3 & 63) << 8);
                i4 = i5;
            } else {
                int i7 = i2 + 1;
                if (i7 + i3 > i) {
                    break;
                }
                if (sb.length() > 0) {
                    sb.append('.');
                }
                sb.append(new java.lang.String(bArr, i7, i3));
                i2 += i3 + 1;
                i4 = i5;
            }
        }
        return sb.toString();
    }

    static byte[] udp(long j, int i, byte[] bArr, int i2) {
        java.net.DatagramSocket datagramSocket;
        java.net.DatagramSocket datagramSocket2 = null;
        try {
            datagramSocket = new java.net.DatagramSocket();
            try {
                datagramSocket.setSoTimeout(i2);
                datagramSocket.send(new java.net.DatagramPacket(bArr, bArr.length, java.net.InetAddress.getByName(ipString(j)), i));
                byte[] bArr2 = new byte[1024];
                java.net.DatagramPacket datagramPacket = new java.net.DatagramPacket(bArr2, 1024);
                datagramSocket.receive(datagramPacket);
                byte[] copyOf = java.util.Arrays.copyOf(bArr2, datagramPacket.getLength());
                datagramSocket.close();
                return copyOf;
            } catch (java.lang.Exception unused) {
                if (datagramSocket != null) {
                    datagramSocket.close();
                }
                return null;
            } catch (java.lang.Throwable th) {
                th = th;
                datagramSocket2 = datagramSocket;
                if (datagramSocket2 != null) {
                    datagramSocket2.close();
                }
                throw th;
            }
        } catch (java.lang.Exception unused2) {
            datagramSocket = null;
        } catch (java.lang.Throwable th2) {
            th = th2;
        }
    }

    static java.lang.String mdnsName(long j) {
        byte b;
        byte b2;
        try {
            java.io.ByteArrayOutputStream byteArrayOutputStream = new java.io.ByteArrayOutputStream();
            byteArrayOutputStream.write(new byte[]{0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0});
            java.lang.String[] split = ((j & 255) + "." + ((j >> 8) & 255) + "." + ((j >> 16) & 255) + "." + (255 & (j >> 24)) + ".in-addr.arpa").split("\\.");
            int length = split.length;
            for (int i = 0; i < length; i++) {
                java.lang.String str = split[i];
                byteArrayOutputStream.write(str.length());
                byteArrayOutputStream.write(str.getBytes());
            }
            byteArrayOutputStream.write(new byte[]{0, 0, 12, Byte.MIN_VALUE, 1});
            byte[] udp = udp(j, 5353, byteArrayOutputStream.toByteArray(), 600);
            if (udp == null || udp.length < 12) {
                return null;
            }
            if ((udp[6] & 255) == 0 && (udp[7] & 255) == 0) {
                return null;
            }
            int i2 = ((udp[4] & 255) << 8) | (udp[5] & 255);
            int i3 = 12;
            for (int i4 = 0; i4 < i2; i4++) {
                while (true) {
                    if (i3 < udp.length && (b2 = udp[i3]) != 0) {
                        if ((b2 & 192) == 192) {
                            i3++;
                            break;
                        }
                        i3 += (b2 & 255) + 1;
                    }
                }
                i3 += 5;
            }
            while (true) {
                if (i3 >= udp.length || (b = udp[i3]) == 0) {
                    break;
                } else if ((b & 192) == 192) {
                    i3++;
                    break;
                } else {
                    i3 += (b & 255) + 1;
                }
            }
            int i5 = i3 + 1;
            int i6 = i5 + 10;
            if (i6 <= udp.length && (((udp[i5] & 255) << 8) | (udp[i5 + 1] & 255)) == 12) {
                java.lang.String str2 = dnsName(udp, udp.length, i6).split("\\.")[0];
                if (str2.length() > 0) {
                    return str2;
                }
                return null;
            }
            return null;
        } catch (java.lang.Exception unused) {
            return null;
        }
    }

    static java.lang.String nbnsName(long j) {
        try {
            byte[] bArr = new byte[50];
            bArr[0] = 78;
            bArr[1] = 66;
            bArr[5] = 1;
            bArr[12] = 32;
            bArr[13] = 67;
            int i = 14;
            bArr[14] = 75;
            for (int i2 = 0; i2 < 30; i2++) {
                bArr[i2 + 15] = 65;
            }
            bArr[47] = 33;
            bArr[49] = 1;
            byte[] udp = udp(j, 137, bArr, 600);
            if (udp != null && udp.length >= 70) {
                if ((udp[12] & 255) != 192) {
                    i = 46;
                }
                int i3 = i + 10;
                if (i3 + 16 <= udp.length && (udp[i3] & 255) >= 1) {
                    java.lang.String trim = new java.lang.String(udp, i3 + 1, 15).trim();
                    if (trim.length() > 0) {
                        return trim;
                    }
                    return null;
                }
                return null;
            }
            return null;
        } catch (java.lang.Exception unused) {
            return null;
        }
    }

    static java.lang.String reverseDns(final long j) {
        java.util.concurrent.ExecutorService newSingleThreadExecutor = java.util.concurrent.Executors.newSingleThreadExecutor();
        try {
            java.lang.String str = (java.lang.String) newSingleThreadExecutor.submit(new java.util.concurrent.Callable() { // from class: com.jo0sef.netscope.Net$$ExternalSyntheticLambda5
                @Override // java.util.concurrent.Callable
                public final java.lang.Object call() {
                    return com.jo0sef.netscope.Net.lambda$reverseDns$1(j);
                }
            }).get(1500L, java.util.concurrent.TimeUnit.MILLISECONDS);
            newSingleThreadExecutor.shutdownNow();
            return str;
        } catch (java.lang.Exception unused) {
            newSingleThreadExecutor.shutdownNow();
            return null;
        } catch (java.lang.Throwable th) {
            newSingleThreadExecutor.shutdownNow();
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ java.lang.String lambda$reverseDns$1(long j) throws java.lang.Exception {
        java.lang.String ipString = ipString(j);
        java.lang.String canonicalHostName = java.net.InetAddress.getByName(ipString).getCanonicalHostName();
        if (canonicalHostName == null || canonicalHostName.equals(ipString)) {
            return null;
        }
        return canonicalHostName.split("\\.")[0];
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class Bonjour {
        android.net.wifi.WifiManager.MulticastLock lock;
        android.net.nsd.NsdManager nsd;
        boolean resolving;
        boolean stopped;
        final java.util.List<android.net.nsd.NsdManager.DiscoveryListener> listeners = new java.util.ArrayList();
        final java.util.LinkedList<android.net.nsd.NsdServiceInfo> queue = new java.util.LinkedList<>();
        final java.util.Map<java.lang.Long, java.lang.String> names = new java.util.concurrent.ConcurrentHashMap();
        final java.util.Map<java.lang.Long, java.util.Set<java.lang.String>> types = new java.util.concurrent.ConcurrentHashMap();

        /* JADX INFO: Access modifiers changed from: package-private */
        public void start(android.content.Context context) {
            try {
                android.net.wifi.WifiManager.MulticastLock createMulticastLock = ((android.net.wifi.WifiManager) context.getApplicationContext().getSystemService("wifi")).createMulticastLock("netscope");
                this.lock = createMulticastLock;
                createMulticastLock.setReferenceCounted(false);
                this.lock.acquire();
                this.nsd = (android.net.nsd.NsdManager) context.getSystemService("servicediscovery");
                java.lang.String[] strArr = {"_http._tcp", "_airplay._tcp", "_raop._tcp", "_googlecast._tcp", "_ipp._tcp", "_printer._tcp", "_smb._tcp", "_device-info._tcp", "_companion-link._tcp", "_workstation._tcp", "_hap._tcp", "_spotify-connect._tcp", "_ssh._tcp", "_androidtvremote2._tcp", "_adb._tcp"};
                for (int i = 0; i < 15; i++) {
                    java.lang.String str = strArr[i];
                    android.net.nsd.NsdManager.DiscoveryListener discoveryListener = new android.net.nsd.NsdManager.DiscoveryListener() { // from class: com.jo0sef.netscope.Net.Bonjour.1
                        @Override // android.net.nsd.NsdManager.DiscoveryListener
                        public void onDiscoveryStarted(java.lang.String str2) {
                        }

                        @Override // android.net.nsd.NsdManager.DiscoveryListener
                        public void onDiscoveryStopped(java.lang.String str2) {
                        }

                        @Override // android.net.nsd.NsdManager.DiscoveryListener
                        public void onServiceLost(android.net.nsd.NsdServiceInfo nsdServiceInfo) {
                        }

                        @Override // android.net.nsd.NsdManager.DiscoveryListener
                        public void onStartDiscoveryFailed(java.lang.String str2, int i2) {
                        }

                        @Override // android.net.nsd.NsdManager.DiscoveryListener
                        public void onStopDiscoveryFailed(java.lang.String str2, int i2) {
                        }

                        @Override // android.net.nsd.NsdManager.DiscoveryListener
                        public void onServiceFound(android.net.nsd.NsdServiceInfo nsdServiceInfo) {
                            synchronized (com.jo0sef.netscope.Net.Bonjour.this.queue) {
                                com.jo0sef.netscope.Net.Bonjour.this.queue.add(nsdServiceInfo);
                            }
                            com.jo0sef.netscope.Net.Bonjour.this.pump();
                        }
                    };
                    this.listeners.add(discoveryListener);
                    try {
                        this.nsd.discoverServices(str, 1, discoveryListener);
                    } catch (java.lang.Exception unused) {
                    }
                }
            } catch (java.lang.Exception unused2) {
            }
        }

        void pump() {
            synchronized (this.queue) {
                if (!this.resolving && !this.stopped && !this.queue.isEmpty()) {
                    android.net.nsd.NsdServiceInfo poll = this.queue.poll();
                    this.resolving = true;
                    try {
                        this.nsd.resolveService(poll, new android.net.nsd.NsdManager.ResolveListener() { // from class: com.jo0sef.netscope.Net.Bonjour.2
                            @Override // android.net.nsd.NsdManager.ResolveListener
                            public void onResolveFailed(android.net.nsd.NsdServiceInfo nsdServiceInfo, int i) {
                                synchronized (com.jo0sef.netscope.Net.Bonjour.this.queue) {
                                    com.jo0sef.netscope.Net.Bonjour.this.resolving = false;
                                }
                                com.jo0sef.netscope.Net.Bonjour.this.pump();
                            }

                            @Override // android.net.nsd.NsdManager.ResolveListener
                            public void onServiceResolved(android.net.nsd.NsdServiceInfo nsdServiceInfo) {
                                try {
                                    java.net.InetAddress host = nsdServiceInfo.getHost();
                                    if (host instanceof java.net.Inet4Address) {
                                        long ipLong = com.jo0sef.netscope.Net.ipLong(host.getHostAddress());
                                        java.lang.String serviceType = nsdServiceInfo.getServiceType() == null ? "" : nsdServiceInfo.getServiceType();
                                        com.jo0sef.netscope.Net.Bonjour.this.names.put(java.lang.Long.valueOf(ipLong), nsdServiceInfo.getServiceName() == null ? "" : nsdServiceInfo.getServiceName());
                                        java.util.Set<java.lang.String> set = com.jo0sef.netscope.Net.Bonjour.this.types.get(java.lang.Long.valueOf(ipLong));
                                        if (set == null) {
                                            set = java.util.Collections.synchronizedSet(new java.util.HashSet());
                                            com.jo0sef.netscope.Net.Bonjour.this.types.put(java.lang.Long.valueOf(ipLong), set);
                                        }
                                        set.add(serviceType);
                                    }
                                } catch (java.lang.Exception unused) {
                                }
                                synchronized (com.jo0sef.netscope.Net.Bonjour.this.queue) {
                                    com.jo0sef.netscope.Net.Bonjour.this.resolving = false;
                                }
                                com.jo0sef.netscope.Net.Bonjour.this.pump();
                            }
                        });
                    } catch (java.lang.Exception unused) {
                        synchronized (this.queue) {
                            this.resolving = false;
                        }
                    }
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public void stop() {
            this.stopped = true;
            for (android.net.nsd.NsdManager.DiscoveryListener discoveryListener : this.listeners) {
                try {
                    this.nsd.stopServiceDiscovery(discoveryListener);
                } catch (java.lang.Exception unused) {
                }
            }
            try {
                android.net.wifi.WifiManager.MulticastLock multicastLock = this.lock;
                if (multicastLock == null || !multicastLock.isHeld()) {
                    return;
                }
                this.lock.release();
            } catch (java.lang.Exception unused2) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void scan(final android.content.Context context, final com.jo0sef.netscope.Net.Bonjour bonjour, final com.jo0sef.netscope.Net.Listener listener) {
        new java.lang.Thread(new java.lang.Runnable() { // from class: com.jo0sef.netscope.Net$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                com.jo0sef.netscope.Net.lambda$scan$5(com.jo0sef.netscope.Net.Listener.this, context, bonjour);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$scan$5(final com.jo0sef.netscope.Net.Listener listener, final android.content.Context context, com.jo0sef.netscope.Net.Bonjour bonjour) {
        java.util.concurrent.ConcurrentHashMap concurrentHashMap;
        java.util.concurrent.ConcurrentHashMap concurrentHashMap2;
        java.util.concurrent.ExecutorService executorService;
        long[] localNet = localNet();
        if (localNet == null) {
            listener.done(new java.util.ArrayList());
            return;
        }
        int i = (int) localNet[1];
        long j = (4294967295 << (32 - ((i < 22 || i > 30) ? 24 : 24))) & 4294967295L;
        long j2 = localNet[0];
        long j3 = j2 & j;
        final long j4 = (~j) & 4294967295L;
        java.util.concurrent.ConcurrentHashMap concurrentHashMap3 = new java.util.concurrent.ConcurrentHashMap();
        final java.util.concurrent.atomic.AtomicInteger atomicInteger = new java.util.concurrent.atomic.AtomicInteger();
        com.jo0sef.netscope.Net.Dev dev = new com.jo0sef.netscope.Net.Dev();
        dev.ip = j2;
        dev.me = true;
        dev.ping = 0.0d;
        concurrentHashMap3.put(java.lang.Long.valueOf(j2), dev);
        listener.device(dev);
        java.util.concurrent.ExecutorService newFixedThreadPool = java.util.concurrent.Executors.newFixedThreadPool(20);
        long j5 = 1;
        while (j5 < j4) {
            final long j6 = j3 + j5;
            if (j6 == j2) {
                atomicInteger.incrementAndGet();
                concurrentHashMap2 = concurrentHashMap3;
                executorService = newFixedThreadPool;
            } else {
                final java.util.concurrent.ConcurrentHashMap concurrentHashMap4 = concurrentHashMap3;
                concurrentHashMap2 = concurrentHashMap3;
                executorService = newFixedThreadPool;
                executorService.submit(new java.lang.Runnable() { // from class: com.jo0sef.netscope.Net$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        com.jo0sef.netscope.Net.lambda$scan$2(j6, concurrentHashMap4, listener, atomicInteger, j4);
                    }
                });
            }
            j5++;
            newFixedThreadPool = executorService;
            concurrentHashMap3 = concurrentHashMap2;
        }
        java.util.concurrent.ConcurrentHashMap concurrentHashMap5 = concurrentHashMap3;
        java.util.concurrent.ExecutorService executorService2 = newFixedThreadPool;
        executorService2.shutdown();
        try {
            executorService2.awaitTermination(60L, java.util.concurrent.TimeUnit.SECONDS);
        } catch (java.lang.Exception unused) {
        }
        for (java.util.Map.Entry<java.lang.Long, java.lang.String> entry : readArp().entrySet()) {
            long longValue = entry.getKey().longValue();
            if ((longValue & j) == j3 && longValue != j2) {
                java.util.concurrent.ConcurrentHashMap concurrentHashMap6 = concurrentHashMap5;
                com.jo0sef.netscope.Net.Dev dev2 = (com.jo0sef.netscope.Net.Dev) concurrentHashMap6.get(java.lang.Long.valueOf(longValue));
                if (dev2 == null) {
                    dev2 = new com.jo0sef.netscope.Net.Dev();
                    dev2.ip = longValue;
                    concurrentHashMap6.put(java.lang.Long.valueOf(longValue), dev2);
                    concurrentHashMap = concurrentHashMap6;
                    listener.device(dev2);
                } else {
                    concurrentHashMap = concurrentHashMap6;
                }
                dev2.mac = entry.getValue();
                concurrentHashMap5 = concurrentHashMap;
            }
        }
        java.util.concurrent.ConcurrentHashMap concurrentHashMap7 = concurrentHashMap5;
        java.util.concurrent.ExecutorService newFixedThreadPool2 = java.util.concurrent.Executors.newFixedThreadPool(8);
        for (final com.jo0sef.netscope.Net.Dev dev3 : concurrentHashMap7.values()) {
            if (!dev3.me) {
                newFixedThreadPool2.submit(new java.lang.Runnable() { // from class: com.jo0sef.netscope.Net$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        com.jo0sef.netscope.Net.lambda$scan$3(com.jo0sef.netscope.Net.Dev.this, context);
                    }
                });
            }
        }
        newFixedThreadPool2.shutdown();
        try {
            newFixedThreadPool2.awaitTermination(30L, java.util.concurrent.TimeUnit.SECONDS);
        } catch (java.lang.Exception unused2) {
        }
        if (bonjour != null) {
            for (com.jo0sef.netscope.Net.Dev dev4 : concurrentHashMap7.values()) {
                java.lang.String str = bonjour.names.get(java.lang.Long.valueOf(dev4.ip));
                if (str != null && str.length() > 0) {
                    dev4.bonjour = str;
                }
                java.util.Set<java.lang.String> set = bonjour.types.get(java.lang.Long.valueOf(dev4.ip));
                if (set != null) {
                    dev4.services.addAll(set);
                }
            }
        }
        java.util.ArrayList arrayList = new java.util.ArrayList(concurrentHashMap7.values());
        java.util.Collections.sort(arrayList, new java.util.Comparator() { // from class: com.jo0sef.netscope.Net$$ExternalSyntheticLambda2
            @Override // java.util.Comparator
            public final int compare(java.lang.Object obj, java.lang.Object obj2) {
                int compare;
                compare = java.lang.Long.compare(((com.jo0sef.netscope.Net.Dev) obj).ip, ((com.jo0sef.netscope.Net.Dev) obj2).ip);
                return compare;
            }
        });
        listener.progress(1.0f);
        listener.done(arrayList);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$scan$2(long j, java.util.Map map, com.jo0sef.netscope.Net.Listener listener, java.util.concurrent.atomic.AtomicInteger atomicInteger, long j2) {
        int[] iArr;
        try {
            double ping = ping(ipString(j), 1);
            boolean z = ping >= 0.0d;
            java.util.ArrayList arrayList = new java.util.ArrayList();
            for (int i : z ? PROBE_PORTS : new int[]{80, 443, 62078, 445}) {
                int tcp = tcp(j, i, z ? 250 : 200);
                if (tcp >= 0) {
                    z = true;
                }
                if (tcp == 1) {
                    arrayList.add(java.lang.Integer.valueOf(i));
                }
            }
            if (z) {
                com.jo0sef.netscope.Net.Dev dev = new com.jo0sef.netscope.Net.Dev();
                dev.ip = j;
                dev.ping = ping;
                dev.ports = arrayList;
                if (map.putIfAbsent(java.lang.Long.valueOf(j), dev) == null) {
                    listener.device(dev);
                }
            }
        } finally {
            int incrementAndGet = atomicInteger.incrementAndGet();
            if (incrementAndGet % 8 == 0) {
                listener.progress((incrementAndGet * 0.9f) / ((float) j2));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static /* synthetic */ void lambda$scan$3(com.jo0sef.netscope.Net.Dev dev, android.content.Context context) {
        java.lang.String reverseDns = reverseDns(dev.ip);
        if (reverseDns == null) {
            reverseDns = mdnsName(dev.ip);
        }
        if (reverseDns == null) {
            reverseDns = nbnsName(dev.ip);
        }
        if (reverseDns != null) {
            dev.host = reverseDns;
        }
        if (dev.mac != null) {
            dev.vendor = vendor(context, dev.mac);
        }
        double d = -1.0d;
        for (int i = 0; i < 2; i++) {
            double ping = ping(ipString(dev.ip), 1);
            if (ping >= 0.0d && (d < 0.0d || ping < d)) {
                d = ping;
            }
        }
        dev.ping = d;
    }
}
