Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089047;
	b=vWHobITDYbKsTmdE0WeR2QrafQwk2H3dkLB/IF3xxVABNoDZ9hQbcxUOtOrVqMJGyEji
	 DuNxkI6TtlZJVPn8M3Y/2tFIaTi6mYoOBCJVYcuvI9CaXtqUxMqT0fuwYov3wH6G/9EOx
	 1OfZgas6gM9YFD09aIrwzULpnbp7r1tC+BzJJ3UEW/usBO6lSXvS1p9EgiX/gzFsINFXp
	 cdSh9F0wfVP8klvpp6AOAElnKgTQCY7nGm8edskq+/kQVka+IxzbKiGA7PK3OmEJTbEXO
	 RIKa8UC7IDd08aPWNHUeTlwWoecoiKecXuKjwtqhLKt4R87NGnMF1S7sR2xbklYfNqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7mayiscKn0TB85Be7b3aXStTtSaSu7Agbo7/ORjH8Do=;
	b=qIlNxnaKpAIZGv9dA12Tju47Ri/CJy76fQF7ci85s1zy4d9WDoUVZcfPQ9oQj1RpTR0G
	 G94szQsUkGeuKaNlc8sxLBPMPw4dyeLAeAdfIObwDYJX+o9I6OSGZ8iZerxHv5gqZlgyx
	 lXqXMer5lF+2WK2IQsdgXyYdPP8D7jnL957slshZ+cmtMk1Pw8E9j6QfqlBxX7hZQw2QN
	 TQBV7RgSbWBewrQTf5rEW7mwJ1lXokqJ3td5yUv2BruIgic2o677zNopKdbO1K1lrn61X
	 muLbsVovsHvp6H6TJRhc3DXt/CTwRFl4jT1vLuTutegVMqgDI4LP7U/4te4+M/LW7xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="WB/k10Mj";
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEAF606A32C
	for <linux-ppp@vger.kernel.org>; Sat, 12 Dec 2026 15:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAEAF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WB/k10Mj
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2694152a12.0
        for <linux-ppp@vger.kernel.org>; Sat, 12 Dec 2026 07:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797089045; x=1797693845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7mayiscKn0TB85Be7b3aXStTtSaSu7Agbo7/ORjH8Do=;
        b=WB/k10Mjd2WSiHcbtM0KESDjzWoxgdiFVhRoBfJw77Uk17E/vM7caHYnZeYfp8dZVP
         LTUyyrtaybmaMBdT9as+i7POpoYrdepKTXvJwknLsVJM1iloAVeL/OF1RVtv6JDCZb3K
         S+PeteMAAUjB31MNroVMiTt6NZBMupSp2WugIN+h+70S2d8Gybo4r3TYjyYrmasuowyt
         jg7unrfl7K7VX3Hlr2IAnRL4bZT/OMrlldSfd2vswxZcAzfMnlcVsZZvynEKt8GMLoNu
         g3asETc2BoF0r+tGkwebqelTG7lMptUELn+JejGWrmKr/ktPxKgL6NrhyoEnZnGhUZP+
         3Jsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089045; x=1797693845;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7mayiscKn0TB85Be7b3aXStTtSaSu7Agbo7/ORjH8Do=;
        b=KD9ckTi8dq9C1ZrWF2pC3eZPifDObOikEFFpIwFY1le9oqbi8GKBRHMJuX9fksGdRX
         pLzIjCd2xpD7WnQuvVgCZnjs3MjUpqmC6cgOPIZfkbOBN1gP7p2lj6vi89vl3/fRcztj
         kv30LCjnGEnm39+WxtGnnL+Yi889kKaYwH27VcvnPbljb6OeP+OPqE/XZne5y7g9X1eD
         2ecO1LqTrpJBSA5e+sMeffp4D2n5spmmGX/8SfWML7NRL3oZIzMgwBZoriG3zTmi+w/y
         raGm7bv/N0fHqXNUK4OEXnUBPkBRYyyOWcFebL9WW6CbOP1U4Sl4o0pJF1sMO8MMKOG6
         JriQ==
X-Forwarded-Encrypted: i=1; AL+hErHUGllRiXjg57669E+ezSbzbSii+AzxcDhqAILILNsO1UYuJQigMftk1j7gmsaBxbm0FHjchf6IO4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu2bDoR8+zuv0jbsNDO766WEsx/8n4w7AkMAhLQT09eGZTzmKA
	yFvHABhyfHNiOLOBUXupXeGkWfJAxRngGHPjyC1mwrJjYVdN/7L6jvdDd1JMddwMJw==
X-Gm-Gg: AZFdTZcb6T3O7fwy9GmSK4jpGcZuuvCL4leztMJ2+k0q9umFPaYuxUP0xclUyD6H39h
	nHVgLB63ukOAElUNEafxXVERUbidl9A6lREf+AGaY6V/cqcawO/hSIJHOOl2mh6McpNJ4BYbECb
	gkUFFBFRQ/2oEdVuZZwuYdACM136zRLZfgwqKSj3oVeYD1i25ejvokDMxJDq7G4oJxlQWAIFlnu
	WKD6lmwoCwvCBwERCPB6MI5xtg8aGn/HIKLco1OFeDurj+2Z1X2upvNeH/saVGWWVn40O8wut3x
	fnS/heFHvFHSziAfqjiLKAfbHtcNobyR2TL1o1byygmRwiGl3p5qOSmYg8UclheDVNmASLFp27n
	2xy9VPSd8dIAau498vuPZaoc3qD/L+XfAgA/+HiWFK0Khi5K7RebqP2etdKXbcFmnYH5DqN+YRo
	JyfIPrpz9Ze4iuM1MXOc97ajYyWeMPMuEQWhwExQn8TfhbmW0VxQhuyuOn7DcxbEl27XU50coXM
	sN8YI9rdxEwggxpeR4wYNkx/i05LJjssG6XRPR1ehF7BX8cK/ugObu/035VWVXToJmXFySkZpFA
	JvJ+FecE0jo2FL80ikz3Xphp2QHWo8nL+X+z7vczDCuZCl+1DNJj7ICP/nah/vMpudobX6Ax7j1
	uFFQR5ga9zW2j7btJrubWIEndYn/Hoi1mVjS0EPX+HtEJyLlDGI9pXMvMOwmpR2R4pI2gQirEJ6
	XbEO7vPGvb7NPQW/8+oqy02k+Q5yPPwdNu2VW9kBguVF1KK7vu2r8KQ5Q9izdbVjqRfD/1/QDRo
	2IXw19WhzAJM0TqeqZNqdfBU0CqMMSQ1zOnVFK0aYcLXQWDgffKpJvbpakaUtekZ7IKphfG0gPC
	SPUeaZP281v5pzGWj0JNKgCzW1lrMMQ3b0l/ltx9Aw==
X-Received: by 2002:a05:6938:e042:20b0:c55:5121:cc31 with SMTP id a640c23a62f3a-c55e96a5087mr117782866b.13.1797089044959;
        Sat, 12 Dec 2026 07:24:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513e7a.dip0.t-ipconnect.de. [217.81.62.122])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656a69sm199273766b.6.2026.12.12.07.24.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:24:04 -0800 (PST)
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
Subject: Re: [PATCH net-next 1/3] ppp: transmit data frames without the unit and channel locks
Date: Sat, 12 Dec 2026 16:24:03 +0100
Message-ID: <20261212152403.1186542-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179605359638.3146.9210576638379871377@kernel.org>
References: <20261129144319.1489366-2-julius@bairaktaris.de> <179605359638.3146.9210576638379871377@kernel.org>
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

On Mon, 30 Nov 2026 15:46:36 +0000, netdev-bot+sashiko@kernel.org wrote:
> Can ppp_xmit_lockless() see a channel that ppp_unregister_channel()
> has already torn down?

Yes, while PPPIOCDISCONN or PPPIOCCONNECT races the unregister. That
window is the one the cover letter names, and "ppp: serialize channel
operations with unregister" closes it:
https://lore.kernel.org/netdev/20261119084333.371234-1-26031212468@stu.xidian.edu.cn/

There the unregister holds chan_sem, which both ioctls take, across
its disconnect and the clear of pch->chan.

In a KASAN guest with a delay added in ppp_disconnect_channel() after
pch->ppp is cleared, closing the PPPoE socket during PPPIOCDISCONN under
UDP load oopses on chan->lockless_xmit without that patch, and five
rounds run without a report with it.

> The locked path survives both, because ppp_push() checks pch->chan for
> NULL under downl and drops the frame.

It does not on net-next: ppp_push() takes downl and dereferences
pch->chan without a NULL check, which is the crash that patch fixes for
the locked path.

Julius
