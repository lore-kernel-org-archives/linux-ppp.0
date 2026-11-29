Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963406;
	b=PY8OCdmXWh7h7+mUbUGFzV024uq5c7kevuv6IMWDjuUQBxYhKJUnMwwDqnCcyi8L+MTm
	 gTCBxFH4w8TwHgwOL1ubvxDkYAo8EQMYL3P3PZ4IwTrzbb5ZI0u2PS4sXvzQ0ejRncpa7
	 2axbH0kEGIucdxMUnxqIzIzIljRp0hvbjKUKb2PMeXLYlrW3QZaqFyTyRIHDRaoDlDeRY
	 GJ4uWFjN7tuL1pfG+/N0/sCEnRrtasWGo+YCpZ66bnIqbUMhIjplJOjT8CopYGuZhgkOM
	 h0AFWN+CL9dZcydWSjYFa4nvVA2D4HVbI9oqlbaAGMurohzOPUfK20BzdtZC9yMuXjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZLONH2ggxPn2ZJxzkeaSCdKhhH5vq3uyZ0Ku25c4v8k=;
	b=pJLMtSa41v5/hZWoJVhBdFdg50GOICi+hAkuAYLCetC4a5MY6mcCn9TCy4+O36OFPn5A
	 vOLAnhA0Qnz9Oo3rQTgqS55dAx4h5iBMNuNF48C61NjBPSCboKp4aADeeIPV/uTU1WLA7
	 N0w93DOPS10dhDV+WNEsgPHChLxD0iIW4IJHFn7NvHe+doiVLfbQJpkV9WwsVyxjt6QpV
	 gd23upIdCrfY+hBf6Q7991R481ESHKVPmcL/sME2CrLV+C4+aEDqCszQaRhUz7+9pQJfe
	 7Nl90o9L4k9Rjs9HaClJbnNZ2ZmR5WQXVq3KgxUa1pdcjRDhI6e7gBXray0Mg+gLrYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qTlSsH9y;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C6F8606A6AA
	for <linux-ppp@vger.kernel.org>; Sun, 29 Nov 2026 14:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C6F8606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qTlSsH9y
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5188e4980fso674408166b.2
        for <linux-ppp@vger.kernel.org>; Sun, 29 Nov 2026 06:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963405; x=1796568205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZLONH2ggxPn2ZJxzkeaSCdKhhH5vq3uyZ0Ku25c4v8k=;
        b=qTlSsH9yu7D8X9hwZe/g7c0qCbmZqYFWuYMJ01ilZVaurpl5bU5WRHBvGm3K2Di0Nf
         oEeqrDsWcRKmEX22LBxab3AI0F+dcHK9V5zZ3VGi3ZD/bcpc0DrJxEOdOMSRuwAInESm
         U98hAkv96B7E4e48D03kjXBmyWcCIhv5Cb2+mWza+HyHf3AMnn0hvUZSdBVnmDBC2CK6
         aS9W4/gbndxcNmgQ6KkQXGeaw9shbrpeLG1m4o1uC+P/fU/0EORJnUDHYnQ/RQoXclSh
         raEZxatLzWKJ59hajtf+7mawpg2/Mz42a2Nu0/5kbNylM/1QNIvKqpII2MEXrNc25Jm1
         bP9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963405; x=1796568205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZLONH2ggxPn2ZJxzkeaSCdKhhH5vq3uyZ0Ku25c4v8k=;
        b=jt5oK59HkIMQqUkE3QPItt3AOJCuit7dF+cHa3X6FyFxnOrmgauK9ukiEhQ4Szobf+
         U2iK5PwxyiXGk/c06Si+WVAkSH4je9mTEC8D8FTIrMubl16OciSQB/2+FAd2fP9os0ht
         793An2SPsQaVHMR3snZ5MapOjut/MWEEqSDfh5ZzIbMNyChHUmpWlbEuAr7TjmHl7GBj
         koGAvo/ICgv0HDV8y/Lii6HKrSb5eb+7jbb4agEg1Jp1soAD1tzJo6y0ChuJCA5Bfmml
         T8izm9/r+f+jkyPpFw43s6gP1Ii0/dXdo7TynEYvT8AdcrxxetnDS+d7yn8b2g6Hmw6w
         i02w==
X-Forwarded-Encrypted: i=1; AL+hErEgIX5G1C4/1/5zo1bMe4pey+WFV1b/8qHoRFA3nV+ftftxZBteI5H+0oofxWmiCrJqK2FzY/OQVzw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sHd4T24RG5DIxgBjIxPcea3QBnooyxZ9jELQ6Chdc1vIEoJwl
	Yjy+eChCbvYcTe5o5E0aQNhPxXgM0Ax4sM11gTsHwpve6gGi5Se1eup2oB1lbHOiDg==
X-Gm-Gg: AZFdTZe4FgWS4m7VSbxpuId08bHCiXhbwP4k7ONj8uiEIBMrihLVDYX/jlxHanHgohO
	fTIq/2URG0/T0F2lf6ifVz1WG4hEp4a3H71UVG1oW5rHPM5rxmfHUIszkV3YaLneF16lZXLjZ/m
	sPmJTFPAP/LbTkUN0bZVn0thlKR9xdC+1cdB9NDaHofw/iRPRJrdqeW1e3PKip7DS/ZrkLFkwhV
	wdEu+E8pbZtiHeeyIy+2qt8CcowA9trjvGW9yAsSl/kftgWnSMzS//PHLx2oAJP6+SL+OmwxsKX
	eoMo37qk4Gcfo0W87ZL5AdV62YtPa1PJRb5v3FX2W8E5ETt+bzJYD/CdHpcTNhOY49G76KGfBLL
	rt1Ru32KJl+LG2VQUsuUN18sXNKMOiFHhTKoBN8Yaj7iwtNS8zU9Mhl+xR3dIX66C85TqgVtEP6
	aPzauxExWdrBSuDSXpFWHC99wa7dZPISNi5UJq91pEP5vcF8td8skYIC6qLoaHNkks9naWB5X5z
	NdnJ1oaTdJPyPv5V6eaqec7IwKmJzCu0VVlSpEKAHM0SiRKzkghji/23m2iOKdoOM6ZjTukk+b1
	SY0PoQ27oxvv28CZGJffu4Xcvr1YCzdmCxKt/gGEAXYGx83hwMxaR8mxTAxlfANaaCmo5j2jwp+
	YCVfWuwS/L4T/bAI0gmSkTC7hYS0r2TJs5K6vEsNYvbjgNK4Kovda5yjvKitb1qnXLNS2S985fy
	uOPAgC8MnQioOXTGVpU6yEwheEU/Gb6bHVXu24UwSSSh1fg3BngUlECX0h17gqrYeSvq4bTCBWO
	dir9FHW8A05fBikUybJ2K5Cj8BUsUp2+N0iioOnBZhcV9dIj+Oy48Ega+1DVDDdWypDt49Pqaj6
	q2x2KPNq6nf2
X-Received: by 2002:a17:906:4750:b0:c3f:dce3:20d5 with SMTP id a640c23a62f3a-c513a88a462mr1944433466b.22.1795963404770;
        Sun, 29 Nov 2026 06:43:24 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1057883266b.35.2026.11.29.06.43.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:24 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	Guillaume Nault <gnault@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 3/3] selftests: net: ppp: send on PPPoE from every CPU at once
Date: Sun, 29 Nov 2026 15:43:19 +0100
Message-ID: <20261129144319.1489366-4-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129144319.1489366-1-julius@bairaktaris.de>
References: <20261129144319.1489366-1-julius@bairaktaris.de>
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Run one iperf3 stream per CPU, each pinned with taskset, over the PPPoE
session. Count the IPv4 and IPv6 session frames leaving the client's
veth with flower filters and check that they match the frames and bytes
ppp0 counted. A frame sent while the counters are read can be counted by
only one of them, so they are read until two reads 100 ms apart agree.
This covers concurrent use of the PPP transmit path and its per-CPU
statistics.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 tools/testing/selftests/net/ppp/config   |  4 ++
 tools/testing/selftests/net/ppp/pppoe.sh | 83 ++++++++++++++++++++++++
 2 files changed, 87 insertions(+)

diff --git a/tools/testing/selftests/net/ppp/config b/tools/testing/selftests/net/ppp/config
index 843545df8f03..e7ba52a36026 100644
--- a/tools/testing/selftests/net/ppp/config
+++ b/tools/testing/selftests/net/ppp/config
@@ -1,5 +1,9 @@
 CONFIG_IPV6=y
 CONFIG_L2TP=m
+CONFIG_NET_ACT_GACT=m
+CONFIG_NET_CLS_ACT=y
+CONFIG_NET_CLS_FLOWER=m
+CONFIG_NET_SCH_INGRESS=m
 CONFIG_PACKET=y
 CONFIG_PPP=m
 CONFIG_PPP_ASYNC=m
diff --git a/tools/testing/selftests/net/ppp/pppoe.sh b/tools/testing/selftests/net/ppp/pppoe.sh
index f67b51df7490..93c8dbb58818 100755
--- a/tools/testing/selftests/net/ppp/pppoe.sh
+++ b/tools/testing/selftests/net/ppp/pppoe.sh
@@ -17,6 +17,8 @@ cleanup() {
 trap cleanup EXIT
 
 require_command pppoe-server
+require_command taskset
+require_command jq
 ppp_common_init
 modprobe -q pppoe
 
@@ -34,6 +36,82 @@ ip link set "$VETH_CLIENT" netns "$NS_CLIENT"
 ip -netns "$NS_SERVER" link set "$VETH_SERVER" up
 ip -netns "$NS_CLIENT" link set "$VETH_CLIENT" up
 
+# Print the client's ppp0 transmit counters, then those of the IPv4 and
+# IPv6 PPPoE session frames leaving its veth. PPP control frames go to
+# the channel directly and are counted by neither.
+client_tx_stats() {
+	local stat
+
+	for stat in tx_packets tx_bytes; do
+		ip netns exec "$NS_CLIENT" \
+			cat "/sys/class/net/ppp0/statistics/$stat"
+	done
+	tc -n "$NS_CLIENT" -s -j filter show dev "$VETH_CLIENT" egress |
+		jq '[.[].options.actions[0].stats // empty] |
+		    (map(.packets) | add), (map(.bytes) | add)'
+}
+
+# A frame sent while the counters are read can be counted by only one of
+# them. Read them until two reads 100 ms apart agree.
+client_tx_stats_settled() {
+	local prev cur i
+
+	prev=$(client_tx_stats)
+	for ((i = 0; i < 50; i++)); do
+		sleep 0.1
+		cur=$(client_tx_stats)
+		[ "$cur" = "$prev" ] && break
+		prev=$cur
+	done
+	echo "$cur"
+}
+
+# Send TCP streams from every CPU at once, then check that each frame
+# counted by the PPP device left the Ethernet device exactly once.
+ppp_test_parallel() {
+	local ncpus cpu i pids=() before after d=() proto
+
+	# PPP protocol numbers of IPv4 and IPv6
+	tc -n "$NS_CLIENT" qdisc add dev "$VETH_CLIENT" clsact
+	for proto in 0x0021 0x0057; do
+		tc -n "$NS_CLIENT" filter add dev "$VETH_CLIENT" egress \
+			protocol ppp_ses flower ppp_proto "$proto" action pass
+	done
+
+	ncpus=$(nproc)
+	[ "$ncpus" -gt 8 ] && ncpus=8
+	for ((cpu = 0; cpu < ncpus; cpu++)); do
+		ip netns exec "$NS_SERVER" iperf3 -s -1 -D -p $((5301 + cpu))
+		wait_local_port_listen "$NS_SERVER" $((5301 + cpu)) tcp
+	done
+
+	mapfile -t before < <(client_tx_stats_settled)
+	for ((cpu = 0; cpu < ncpus; cpu++)); do
+		ip netns exec "$NS_CLIENT" taskset -c "$cpu" \
+			iperf3 -c "$IP_SERVER" -p $((5301 + cpu)) -Z -t 3 \
+			> /dev/null &
+		pids+=($!)
+	done
+	for i in "${pids[@]}"; do
+		wait "$i"
+		check_err $? "iperf3 client failed"
+	done
+	mapfile -t after < <(client_tx_stats_settled)
+
+	# 0-1: ppp0 packets and bytes; 2-3: the same on the veth
+	for i in 0 1 2 3; do
+		d[i]=$((after[i] - before[i]))
+	done
+	echo "ppp0: ${d[0]} packets, ${d[1]} bytes; veth: ${d[2]}, ${d[3]}"
+
+	[ "${d[0]}" -gt 0 ] && [ "${d[0]}" -eq "${d[2]}" ]
+	check_err $? "PPP and Ethernet packet counts differ"
+
+	# Ethernet (14), PPPoE (6) and PPP protocol (2) header per frame
+	[ "${d[3]}" -eq $((d[1] + 22 * d[0])) ]
+	check_err $? "PPP and Ethernet byte counts differ"
+}
+
 # Start socat as syslog listener
 socat -v -u UNIX-RECV:/dev/log OPEN:/dev/null > "$PPPOE_LOG" 2>&1 &
 SOCAT_PID=$!
@@ -53,6 +131,11 @@ ppp_test_connectivity
 
 log_test "PPPoE"
 
+RET=0
+ppp_test_parallel
+
+log_test "PPPoE parallel transmit"
+
 # Dump syslog messages if the test failed
 if [ "$RET" -ne 0 ]; then
 	while read -r _sign _date _time len _from _to
-- 
2.53.0

