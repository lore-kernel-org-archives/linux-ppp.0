Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691099;
	b=nfTULUXruhRvV6bZFaXI5tGykoNn+SOelwM6IO43pXhrfQv7fEDIru4nSDed4VLxgZ1W
	 0BKiLTyV032kYbppXBCrBMXQ05dlsGJquokiu6xfsogULTTCDMRl0sD62S+jakFs46Bbv
	 JAZiCRInSfDDvHZoWCBbk1giVEWml+n3F02Wx3NEQZyF3ybW/7UmV0rF6twGasNZB/DcZ
	 LVAK3QPnd7Ir4QcR4mlaWs6iuBPmM1jrsCkGjgiPcsaEgQgKG1lcu1KnCvpg+KzDWDaI4
	 1pgneJyS3Y/77Ws6Tih+BuCnjXzDn1UiEMcP7Vv3rDYnPxGhx9ttEBlcGlMZiro3/Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ZnMhCxZXwM8MQR24/9w09eoGfloMXvwU5GSiP5fLBOA=;
	b=ClLMFpTF4c9KHSWfWv0SoBm7cwKRLWg2AZpoLH+C/d+4+wZWP5yjFn1JnjG471QVpqAN
	 FZCKxXWkN0QQsOEQyznbBd80i7uM4MfY9xrptf44zIzPlnkH0/haOaDGlGf3KzacNjbEA
	 rG0tXNaaxDHo0BYD6Ui1fzHAIgyHUCZt4YBiBaf6ucV5h/UOgG1N/tJkaNkIBHfqk4Kph
	 yTRvdoNd0JTjkRx6KK2m+qMcOwBaK9I0tFKsG12+mzWe2sB3lb0mSjhaX6qtOQe9Z86SY
	 XUmMhmka2QI4kQ46RozzhaMHPJR0qLUYAmnv85iX4rlawrHRCyCbzIO6187/5I9qgIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kYfPvaeV;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA9E606A31D
	for <linux-ppp@vger.kernel.org>; Tue,  8 Dec 2026 00:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kYfPvaeV
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-946038e22f5so56639485a.0
        for <linux-ppp@vger.kernel.org>; Mon, 07 Dec 2026 16:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796691097; x=1797295897; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZnMhCxZXwM8MQR24/9w09eoGfloMXvwU5GSiP5fLBOA=;
        b=kYfPvaeVHKYj6uIkdlDnxN1OV9XISJC2K7I2kLJlV0yee7CASa7r5FU6U2lWT6liI5
         nSAcCREuEFjOjXUXkFb79bS6I74g/2awWvbaC6lZy2ecTcJ9sKVwsbr59Gb9kEwnIJ1A
         WQdUYc67z/MePlb01VNN1BEsgk5PfrkHZXyf4G5kXISNhxHv4YxohTSxqQg6xvlBUWgL
         O36kQczEHA5gg08oi4QXUyacYG5QTge1XW1MfAgitcutNymUU085xqy4UcDQ+QOLmGlD
         y3SBvpLMJQVLQRO9ZXx93FaiyLZ5ArwkNWUIbsexlJp0/5CEhjvaCG4v/nlPZiVnUoQw
         TTyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691097; x=1797295897;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZnMhCxZXwM8MQR24/9w09eoGfloMXvwU5GSiP5fLBOA=;
        b=n2rJ9ao4n5rrlIwiHHw0Ph4Hv5ZfmP/zKbPDfe3PKIPt+5xtUrEVjHHYA32hxijKnt
         xa8v6YmXnIGc/qL/51JdPaSDH3HPvYkuF7z5b6+fiDYMO39+Va2CLHuM6tWCuQuYzQ5J
         3AKlyPNzXfT0yaqg8Xb7JGAaX09XKKpM3d1rqhmtujmHfbbND/KCpbTBxw245nqiyl+R
         I4G7C7nC5m4SIq0KWVzcWeMLJ5ZraUw5bReZb03I/dyqwRb5BXq8zcuBGrIgFoCHeQd/
         oyz+44dTODFo1AF6bBFVUKmhGHv0IJn+RKWuZV7W2gUgNZ0k9FmXtQAbAwDveASUHzEN
         bISg==
X-Forwarded-Encrypted: i=1; AL+hErEtiQD+5O0LFRBFq9IU3zkswOu09shdZmRjIhW6q5XLdClHZy9TXkbgtJnA6HzCTjjm8/c6j+Xm5QY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8qvFVwUhhCr1bBB3HQETtxn9C1Ui01fM0Rc1kJjBGm/dqVVjA8
	KC2yBtrzXJLBpi7cZPO26V9Jz9Y2Q+16GqzPUx+6jGhUcTdRkwnFhTkmCjJR7kJgh5PIMEWnv0P
	OjcFP8OdHMg==
X-Received: from qkkc14.prod.google.com ([2002:a05:620a:11ae:b0:945:c201:990f])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:2913:b0:949:57b4:387a
 with SMTP id af79cd13be357-94a827e28fdmr1867038285a.36.1796691097123; Mon, 07
 Dec 2026 16:51:37 -0800 (PST)
Date: Mon, 07 Dec 2026 19:51:36 -0500
In-Reply-To: <20261129144319.1489366-1-julius@bairaktaris.de>
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261129144319.1489366-1-julius@bairaktaris.de>
Message-ID: <willemb.2165ee791c178@google.com>
Subject: Re: [PATCH net-next 0/3] ppp: transmit data frames without the unit
 and channel locks
From: Willem de Bruijn <willemb@google.com>
To: Julius Bairaktaris <julius@bairaktaris.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Qingfang Deng <qingfang.deng@linux.dev>, Guillaume Nault <gnault@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Haoli Zhang <26031212468@stu.xidian.edu.cn>, 
	linux-ppp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Julius Bairaktaris wrote:
> Every data frame sent on a PPP unit takes ppp->wlock in
> ppp_xmit_process() and the channel's downl in ppp_push(), so CPUs that
> send on one unit at the same time go through the channel and the lower
> device one frame at a time. On a router that shapes its upload with
> cake_mq on an ifb in front of a PPPoE device, the CAKE instance of each
> CPU dequeues into that one ppp device.
> 
> Patch 1 sends a data frame straight to the channel when none of the work
> done under those locks applies, for a channel that opts in with a new
> lockless_xmit flag. Patch 2 sets the flag for PPPoE. Patch 3 adds a
> selftest that sends from every CPU at once and compares the PPP and
> Ethernet counters.
> 
> Measured on the bench: on a Xiaomi AX3600 (IPQ8074, four Cortex-A53)
> uploading over PPPoE with 8 TCP streams, shaped to 160 Mbit/s by cake_mq
> on ifb4pppoe-wan, the router's CPU time fell from 24.2 % to 21.0 % of
> 400 % with patches 1 and 2 on its 6.18 kernel (three interleaved pairs
> of 60 s runs, 23.8-24.8 % against 18.9-22.6 %), at the same goodput of
> 149.6 to 150.0 Mbit/s and the same latency under load.
> 
> Patch 1 relies on ppp_unregister_channel() clearing pch->chan only after
> ppp_disconnect_channel() has removed the channel from ppp->channels and
> waited for a grace period. A PPPIOCDISCONN running at the same time lets
> the unregister skip that wait today; "ppp: serialize channel operations
> with unregister" closes that window:
> https://lore.kernel.org/netdev/20261119084333.371234-1-26031212468@stu.xidian.edu.cn/
> 
> In a 4-CPU KVM guest, pppoe.sh and ppp_async.sh pass in five runs on a
> KASAN and lockdep kernel with the series, and two rounds of stopping the
> client pppd while one TCP and one UDP sender per CPU transmit, then
> reconnecting, end without a report.
> 
> I used Claude (Anthropic) to help write these patches.
> 
> Julius Bairaktaris (3):
>   ppp: transmit data frames without the unit and channel locks
>   pppoe: transmit without the PPP channel lock
>   selftests: net: ppp: send on PPPoE from every CPU at once
> 
>  drivers/net/ppp/ppp_generic.c            | 85 ++++++++++++++++++++++--
>  drivers/net/ppp/pppoe.c                  |  7 +-
>  include/linux/ppp_channel.h              |  1 +
>  tools/testing/selftests/net/ppp/config   |  4 ++
>  tools/testing/selftests/net/ppp/pppoe.sh | 83 +++++++++++++++++++++++
>  5 files changed, 170 insertions(+), 10 deletions(-)
> 
> 
> base-commit: f89726ffabef1b08c52e6163b7ab94b0d5f15503
> -- 
> 2.53.0
> 

Please address or respond to the sashiko reviews

pw-bot: cr

