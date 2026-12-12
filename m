Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089048;
	b=FSeEHkUHxSX56mTENBgrgNDV/tefP01x8nH0KKVpI8mR+BTR8IiQT4Yes3XczobmJbzD
	 UDyNu5O7kWiq4lgnTOkAfjwezTlxipkW07WEVJZ1M/ajKJ4zhL+Mu/wrK9lbkML3J8sSs
	 W2QENOD0Sov5tDtBes7RFU70kXxTrrBtXOn7fSLBH4+x7iS1SOiYZK1fdcIwbS6SVOyBS
	 34WoOIGa5GOoncOXSezGdVQwwnkhXzrYlSCGDbFkKeNXKmbPJlfdr3lbxDY9WLhlyTRYZ
	 oDgrYZd7jfESVvXip41O/bRAU2EcyQ7uYUBjnmuIxMTL4XywG8AMzC7eFrs/pW2qWmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YOKesQkSLYNMppXeBx0PzOk8irXqfv3EsPhx2iaRfr8=;
	b=xlNzEGGPGhsXKaocrqB0fvzae7nHGWCGSKMuRAOb/dyI/n0PbgiN/0/SCAIPsRyqWU7X
	 hKm67tB4pBAYtojuy3xYHEnGOYYJ+kgQ1xjoFnSTuI/3+kZ/a/sAdaTzqhDgPwQodDk8u
	 PpPIhZNOOVZZQMNd9mA8NAoGbzpGRKnKla8AK5xIIuj/D0LwJHDkxe+s8/hdjPpXGXifB
	 5Vqg3XshfVyv4EeWMTsNyGAFmrr7E7wnppXIFhPdQ83FLMz6aDHCKam2f4RILdl17mLd2
	 HCUElBbQylSev0P5AND1R/+I9rfBdNlLE0BssBBgSJ4U+6ujdgY1CVAJWhAfjIWsQVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TtBKKLvA;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3A6606A685
	for <linux-ppp@vger.kernel.org>; Sat, 12 Dec 2026 15:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C3A6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TtBKKLvA
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5336a723adso240615566b.2
        for <linux-ppp@vger.kernel.org>; Sat, 12 Dec 2026 07:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797089046; x=1797693846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YOKesQkSLYNMppXeBx0PzOk8irXqfv3EsPhx2iaRfr8=;
        b=TtBKKLvA43KqyW652WD6IBWqZBVvTG3f8bL0+TPi9+/Acyqp9hvK/4dbMLokee0pS3
         3ZUnc9C+8zhzzx2sv9rka/dIOHa12cOoI2JEwbTnzrIl1EbQBVJMvFih7QDj/NUgJVzH
         Y/uzXY/bmfHUYOwjwlaKBYTYhj/bvaSztcQDZfhZYG4dM/7OtpbEzm63YYGzEp6CaS+F
         7dKatRakRgd9q1+UbEImB4ACbDA4Kgx/eUu5BNmivMvhUR2mn2aywlQ3gnW2BWVavjOq
         Qg7HQ4jz4tgGK7wQak+A2osDNU0n6gUVM1wXUIRzyKedKIrouLoKxXTYfHAYlLidG3qQ
         2OUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089046; x=1797693846;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YOKesQkSLYNMppXeBx0PzOk8irXqfv3EsPhx2iaRfr8=;
        b=G2N34dfstqqjhgJayzNZq2CwvxdxI/nC0xvplBEJej+rm8RlOTT9nhnBlA/0oR9Xeq
         NZ1LwrjbqUhNg4aeuf7OyQUKSqL4fgH8ZDMTc7LH598H2PeyI9iuL4f05DmzPKnkmfIu
         8TnNk2ip335q6RfEOUQMblpybBv3ee5gcxPW5jwwWIVOULpvXZvhVbpyTrB9Ax/9iwIP
         8hNd6JZEMojV7A7kaiKCRFvQPUFvKXNjz20DdE45eiBKS7OtjybEaWb0VtLhOzAL603x
         xvO9bqLHspXOIZRI5rdbgr9U84WXBOW6VM+LeHHIVHlAHjDYEccmorgO+kvPERd3VJbx
         4pMQ==
X-Forwarded-Encrypted: i=1; AL+hErEwjrdIRJAtHGr3cghuke9WW55JGLhFCJrm9xcTT+CNTTf6zU2McaYCS9KoSvvUrAcwxu2NB30REqU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SeWPzrz4z2DL0rspvpUqYCEZs7sSygD/k9GFneH+SB5o73R2p
	JpZPSzJfXuT8Sgp/2tlV2CGR9CIBpePDXm21wABKMyZ6Rl+i5V6YE6zcjDbTDJYe7g==
X-Gm-Gg: AZFdTZf65zeKt2djCPXm61VarmjMzsKZ/PpAZc2NfkzuXLDMU9FM6Bday+iLOXfJm2Q
	5y4Ooe2/zAc6mtIx1ryHsvLRZyhdMQ1HZc2ogf64KaNC0b2A2Pv15cj1Qfzu8nFgRi1j8DlPbUP
	y7SeQppiWg6q9RoVSYPYEn3NhY3QCwmiVt5sx0eQfvFh3rMEYwshWPdNNj8xaZEOX+dTfK+UexJ
	BEhN//MNebUJiWVlTbWGNYD5pFNU6VhteQJsjR4EMgbJYH0O1PDDzk3ZMjFR0hYE4Gma5up29Mg
	l4e1XEh2nTWdtYLG5rleOnxf42RrkSsYIWdFb39UjFE2IogcuBw2ufIbiXrcRFnOJ2KywJTYJiD
	KQD1DmAEwsVvy+Gb5F5wTaT0BQuoKDtsvH0mVRybLxDlfb4pQ/5GXWw8/Fr94rOhrbGXXOUhAYK
	FMoe9gh8NpbidM6rVxpFm4qSaC4TQDf+oKJ+xqBjkDQ6NIZTFAJFI/fYgV9rXculubSApzGhEwH
	2gLoOo5gmBP9MehAev9VZtTQ8QLby2uOkxb+saG/Imlx7eUYWhEID13OvGk4MgfKdBkNhtG2QO4
	1VDHqNfqBQXHx9F0bQEx8Cuxyc19zfwpGG9+i9BaPXbOeROegbhNuh7qnvJSHUPCO4TT08vYGEx
	rlJfBBX7bRGv0X5KepeyFzzWBP7Qn2/0UIEhijJty0ToDQOr5/mmysWGwkMsLgO46xs4PZeh2Lm
	whEORRXbbfng8MvSSuvXzdyBmAd8KBm+ITG3SyYnS67W/Gx0HC6SIW5XFQizL4J1k6QNszqH8CK
	Ewi6wtrcd+T+5P6KLCx642c8AmXYTUNp6dnA+7+05uTywpbp4KBEuieuMddO2Y7j/EDSowj9I3B
	W3YymXuysicQG0kQq3ykYB8+J174fRZQ9Sg5rxzGZpU=
X-Received: by 2002:a17:906:7315:b0:c55:4376:f908 with SMTP id a640c23a62f3a-c55eddb612amr113166466b.27.1797089046553;
        Sat, 12 Dec 2026 07:24:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513e7a.dip0.t-ipconnect.de. [217.81.62.122])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d09931a6sm203716666b.39.2026.12.12.07.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:24:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	qingfang.deng@linux.dev,
	gnault@redhat.com,
	bigeasy@linutronix.de,
	26031212468@stu.xidian.edu.cn,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 2/3] pppoe: transmit without the PPP channel lock
Date: Sat, 12 Dec 2026 16:24:05 +0100
Message-ID: <20261212152405.1188163-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179605359860.3146.12572744025587000630@kernel.org>
References: <20261129144319.1489366-3-julius@bairaktaris.de> <179605359860.3146.12572744025587000630@kernel.org>
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Mon, 30 Nov 2026 15:46:38 +0000, netdev-bot+sashiko@kernel.org wrote:
> Should the second ppp_disconnect_channel() caller wait for the first one
> to finish the list removal and the grace period?

Yes, and "ppp: serialize channel operations with unregister" does that:
https://lore.kernel.org/netdev/20261119084333.371234-1-26031212468@stu.xidian.edu.cn/

PPPIOCDISCONN runs under chan_sem there, and ppp_unregister_channel()
takes chan_sem before its own ppp_disconnect_channel(), so pppoe_release(),
pppoe_unbind_sock_work() and pppoe_flush_dev() return from
pppox_unbind_sock() only after the channel is off ppp->channels and the
grace period has passed. This series depends on that patch, as its cover
letter says.

Julius
