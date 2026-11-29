Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963402;
	b=Q0X0817ePRvGbrredGl0CG0ZU0b3nUNUNgxp9YSb7EFdiTvsfECYkYEFz3gGOcFJbkut
	 5KonfLZ6kel12l95Xw4nC9SiiTSeYok7qqnwuz57f1lFZN/nruBSndBzCMw/WBF195GTL
	 0CwEIgxIZ+QmwIzkTJFQGu/AiwShY3fYrJeuYwkZ6++im6OoODUdmMXXmGjQIBtUBlT3c
	 ukNs5t8pXzL7HvX3u8nAwecDhjq5BGYk7vobkWOLryQHoV/Y5pME513p9O9gpFQCShxGM
	 yQXWetL9H7p+mIP3LMpCFyLUsjTkOkVRkmxwKtqKEC1idcMl1Y6XM0HEh2czjfPpgPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PCs1nEWfvKWbL6FxjWGTLOUDoACFVo9HH7kzk6QNnU8=;
	b=MkaFnZT+ibcHCYNgJpY1S977+g8Ww321Gv/lVk01PJiaD0h2GvPKDFk4iDpJMpckpD9x
	 iu2Jj3C4W2d/bJkKWUBWSCupAwAr2fFQc9MMvMlZpCfnyHT0vxPaI7cByD7vQSxxrIBcN
	 iMkDZQZRzGGemSw6R5hFMt1Ll8MSulh7ctKaMs5wGTo/EHwDALjuSqAZqrMq28K1wYI6G
	 mHJCyuHeVJDm33JJeC6IcUZNaa85rygKpn4vBvHVGJfcs9z4xPUTTy8BzE8djkBCCOJoU
	 YGqcU8J6ZFJGeKQLckeT7KLSqAEUlQE3g03m/EBHc6YYfW2oHSLplyJWmoGDCiRkTqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AOnkGgA3;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4A3606A329
	for <linux-ppp@vger.kernel.org>; Sun, 29 Nov 2026 14:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C4A3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=AOnkGgA3
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so1597738166b.3
        for <linux-ppp@vger.kernel.org>; Sun, 29 Nov 2026 06:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963401; x=1796568201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PCs1nEWfvKWbL6FxjWGTLOUDoACFVo9HH7kzk6QNnU8=;
        b=AOnkGgA3E81JwC0p8G2YosScCnekoGMF/ikgNlX0Yf35wmu+4mCFp5YDR+Kv+hypWL
         jRT8kR/wzl17g+qG+5DSznEbU0kBI0Ef5bJ3JQDmvOckZSZRPB5NLtisnlWXov5JUw7l
         Ccxnp/ytCF9O7dvRElu6S1A9RKrJfisjQbVQBTz5hE5sK1tkf131T4zyOvbX2x/t+FW6
         b79kRHxRitEBO+0b5MltZBOg5CMv3N3Yupj5o3L0I8PFlzrzTVa4poi2JEmIWMt/maXf
         oZqzqMUQFnKFkXG7vfNvwLWrAZZPHK2ulsizvvr2nJrB+q+Im9Tzhxc/H5iYBn3ja1Jd
         5FyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963401; x=1796568201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCs1nEWfvKWbL6FxjWGTLOUDoACFVo9HH7kzk6QNnU8=;
        b=gH6IR9JhcUNxS4AKGDakNUL8dKqJ5yjT22NtimZoRZZFbLr1Di55Lo+2fl4Bbj+6is
         xfivH/nmzshdRE7e6DaHJPZ5Iy8dDKD+l4TCOUj1DSC7IsmdwSDGFBXG/pdm42Yr9vhr
         HzGwgDeC/Nc/pmO+5CbCQ/DuxRj+rsZd273N/skotCFXqViuxRBolzWana1fE7J4NrcK
         /K5cGiBhc6/lkyigXNo0aWWQ6tF5BDOXA6PwIcymQgRDz7+7d7tAF2+lfx8Vfxyez5H1
         d+zDRFlWgjghwo8bQrfGSTrQZbHLtWTE9hCxIZDba2VMtEONUdIjUerkTOooadQbhalf
         kzdg==
X-Forwarded-Encrypted: i=1; AL+hErH1Nd4DQ4/EoN0LSWxRntwDiEESnSAnHYgYUyjAbRXIwAsXpNL6SeQUP32uU9CC25iZ1v9Hl3M2l8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9j/eRLGN4AjRDJMsqRAokfi2uiddB+YCdKMWr63VXHSwTjVQ1/
	sUvm+iQhIz07EbjG0oDPmibC3HvhAt9iD8/4uHAR9lPvPYfEc4EJF9+4XmtisuQTzA==
X-Gm-Gg: AZFdTZddvFk6wgHSWo2QDG2ld7BaI351/XvgNcLp75zykpIjfzHRDpuxfi5DcC1SEMy
	yj7q+fhrDH+zFuguEOO5OaWZcZrrVfVVrBdqkxYZxiajbnpaLwgCEgHF0je9w9ISyUvbrcrrkBB
	dCUAnrBc13zdcMkPyv4e1iSfAs3ASxm4ytAXb195kBzxn19Rk+a5KK0Otye+sSQKmm1bGKxhQdP
	TQ4wwjePms9bcPKQnQax6KKMKGa2UHAKXVew7c0kIxQsdI5kAmZJUTy9ynmge2696kgJQsvi2oe
	FuTlWF0vXF6DZApndwV3LacPxymMoMgFILWB1vCZKObRa8Ob1wc+8/oxXuQi84UiQKbPofT8xQW
	LG9dxYVlMvg5Fgc1sVvMHouDVvj/wmGFm3EQ7hQY8stjzF04x4O3uGsKRwUkTtI+JeJzRD9+SS8
	GTh132swmauO5wXeawc/GQKEah7RZhrmMReKva/R/7y+nQ2W3I9mE7iI5W0Ry7VXAY06eYMW1Hc
	3fd1XOWcpkeE8TBakeANDohzuPiqI8VgjmrJTPyEWYtS4x6ZFyc5mlJO5ZrOS8v0EBw8v8IJHFX
	DvIhzWX06Tl6FFx7Pq6sGRU4WJMGnENzYrauT1Tfd6SqjFjGUoDSz2QLDFZdOZU6qQq4UrxVRG0
	KWUkMP/U2TPuhX4CIw4sGW+GBlNTAiLmj1y52dy6YkrLLVnb3pYixCs56c7fT28LIPEkmOfbImT
	bufVp2XDZrnEqzNgIXTFeWMmWWKXifZBIFSl/j9HKPW9s9Z24uyyHmZLycT7QAKSqIKroVhjrqW
	g+ez5uPl3RXcWfGWliAFr2WZhQPWof+bx5AOl+0a1xIw5y4QXhijB2TUrqBPeoVaqtd2r6pmrvT
	0eD+P9/PqrVj
X-Received: by 2002:a17:907:d02:b0:c51:558c:7654 with SMTP id a640c23a62f3a-c51558cefc9mr2417738766b.7.1795963400857;
        Sun, 29 Nov 2026 06:43:20 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1057883266b.35.2026.11.29.06.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:20 -0800 (PST)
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
Subject: [PATCH net-next 0/3] ppp: transmit data frames without the unit and channel locks
Date: Sun, 29 Nov 2026 15:43:16 +0100
Message-ID: <20261129144319.1489366-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Every data frame sent on a PPP unit takes ppp->wlock in
ppp_xmit_process() and the channel's downl in ppp_push(), so CPUs that
send on one unit at the same time go through the channel and the lower
device one frame at a time. On a router that shapes its upload with
cake_mq on an ifb in front of a PPPoE device, the CAKE instance of each
CPU dequeues into that one ppp device.

Patch 1 sends a data frame straight to the channel when none of the work
done under those locks applies, for a channel that opts in with a new
lockless_xmit flag. Patch 2 sets the flag for PPPoE. Patch 3 adds a
selftest that sends from every CPU at once and compares the PPP and
Ethernet counters.

Measured on the bench: on a Xiaomi AX3600 (IPQ8074, four Cortex-A53)
uploading over PPPoE with 8 TCP streams, shaped to 160 Mbit/s by cake_mq
on ifb4pppoe-wan, the router's CPU time fell from 24.2 % to 21.0 % of
400 % with patches 1 and 2 on its 6.18 kernel (three interleaved pairs
of 60 s runs, 23.8-24.8 % against 18.9-22.6 %), at the same goodput of
149.6 to 150.0 Mbit/s and the same latency under load.

Patch 1 relies on ppp_unregister_channel() clearing pch->chan only after
ppp_disconnect_channel() has removed the channel from ppp->channels and
waited for a grace period. A PPPIOCDISCONN running at the same time lets
the unregister skip that wait today; "ppp: serialize channel operations
with unregister" closes that window:
https://lore.kernel.org/netdev/20261119084333.371234-1-26031212468@stu.xidian.edu.cn/

In a 4-CPU KVM guest, pppoe.sh and ppp_async.sh pass in five runs on a
KASAN and lockdep kernel with the series, and two rounds of stopping the
client pppd while one TCP and one UDP sender per CPU transmit, then
reconnecting, end without a report.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  ppp: transmit data frames without the unit and channel locks
  pppoe: transmit without the PPP channel lock
  selftests: net: ppp: send on PPPoE from every CPU at once

 drivers/net/ppp/ppp_generic.c            | 85 ++++++++++++++++++++++--
 drivers/net/ppp/pppoe.c                  |  7 +-
 include/linux/ppp_channel.h              |  1 +
 tools/testing/selftests/net/ppp/config   |  4 ++
 tools/testing/selftests/net/ppp/pppoe.sh | 83 +++++++++++++++++++++++
 5 files changed, 170 insertions(+), 10 deletions(-)


base-commit: f89726ffabef1b08c52e6163b7ab94b0d5f15503
-- 
2.53.0

