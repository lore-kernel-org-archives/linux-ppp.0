Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018381;
	b=esoXFA1jHESoECj9SS3HFINzv3XL2iER1o2ANUriKDga25iAVs7Sn3RzwvFnJA5PtTjN
	 mXpzPmbp9oOhGhwA6w6LwYjg8ZGFrC6lLRXir5WB7R1kI07kpahM1RwlsCXE8th6fpvWP
	 uyjmYtqP3ZzUkFVd1IYww1o0TN2fRj/TWaWALV5kqtkmZO1SIzoLPQdCP/Cvwilt41NEZ
	 43JpsBu53A6do4jLOzujGNjN+zFVGJ5lcpMyF0Pg/557LZglS6QKA6Ggj4VEGrIqFizGV
	 F5CZr15AQKQiFU2J9Abk6AASjAOhu8QUwa1tbcaOWs7y01yXTT1S+1ine0L1qFEliZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018381;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O9JxmyEp4/BbXFbWWgDZV2JtS8VPtPaYed8sQNDmg6o=;
	b=g/CtyeqMZjGkmqLM+GNUf+4drE9MR00IUGfKu3Ot5EHl5HFzeQHNvMb7YeJ2vW68enMq
	 VvONMjUuj0IASRYas7QbzXjYiha28gaflt6Y1gkx9Gyv/DRi+1aFCg/2bMSKJiDbcSetP
	 +oXuQnEcZbodT13rDYdXsxlibGQgNnFpydcGMSyCD9yQJz9TvJyTfb2SuNhgndeZYKbYI
	 XPg3iClZXH1WNY6UDg08d1DegFVnXFayd8UOppmiqSh+1fgeHu/oIFI67El8K1qChoqSH
	 o9xkZWouZpJ7xCBLAyMNpN27rkwb8QPFClN+JUB8p6h0S0HcqG+ALHdT6GebTruSwug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wjgOnz31;
	arc=none smtp.remote-ip=91.218.175.230
Received: from mta0.migadu.com (out-230.mta0.migadu.com [91.218.175.230])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4EB606A333
	for <linux-ppp@vger.kernel.org>; Wed, 23 Dec 2026 09:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C4EB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wjgOnz31
X-Envelope-To: linux-ppp@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VPu0sAHSfUv5FsYmGbxz8ghXG8Hcr194Up0mxD9BlPE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798018379; v=1; x=1798623179;
 b=wjgOnz3116xZWYif9AxM2XombjBDPJdQ1Hx6HwUrrRph4NsLmA4XiC5QQ4+mN0tTs0knECP2
 LIB6ujPZbbGIOnhb0Gm8Iyc/IyWclSAJPJCa1p5dT/b9H2NEvOhVjbF1PCct0/DhCgtXOkVK8Zd
 HwtkWUyS8136TZjrOeMoJQQc=
X-Envelope-To: linux-ppp@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b49b688e2612335d;
	Wed, 23 Dec 2026 09:32:58 +0000
X-Mizu-Trace-ID: b49b688e2612335d
X-Migadu-Flow: FLOW_OUT
Message-ID: <77985c5d-e6af-45c0-bf49-b485b2dfe90f@linux.dev>
Date: Wed, 23 Dec 2026 17:32:51 +0800
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] pptp: make the call id table per network namespace
To: GeunSoo Son <soovwv@gmail.com>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, linux-ppp@vger.kernel.org
References: <20261223085511.72263-1-soovwv@gmail.com>
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <20261223085511.72263-1-soovwv@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 2026/12/23 16:55, soovwv wrote:
> The PPTP driver keeps a single call id table, callid_sock[] with
> callid_bitmap, for the whole system. Sockets of every network namespace
> are added to it, and none of its users looks at the namespace:
>
>   - pptp_rcv() calls lookup_chan() with the call id and the source
>     address of the GRE packet only. A packet received in one namespace
>     is delivered to a PPTP socket of another one when both match.
>   - add_chan() refuses a call id that is bound in any namespace, so
>     bind() answers -EBUSY across namespaces.
>   - lookup_chan_dst() makes connect() answer -EALREADY when another
>     namespace has a session with the same peer address and call id.
>
> A process with CAP_NET_RAW in its own network namespace can use this to
> find the call id of a session in another namespace and to pass frames
> to it, which can disrupt the session.
>
> Give each network namespace its own table. The bitmap and the socket
> slots move into one object, struct pptp_call_table, that is published
> through a single RCU pointer in the per namespace data, so a reader
> that sees the table sees both. lookup_chan() uses the namespace of the
> receiving device; add_chan(), del_chan() and lookup_chan_dst() use the
> socket's namespace. The object is about 520 KiB, so a namespace gets it
> on its first bind() and namespaces that never use PPTP only carry a
> pointer and the call id cursor. add_chan() allocates it before taking
> chan_lock and installs it under the lock; when another bind() in the
> same namespace was faster, the unused copy is freed. No global lock is
> held across the allocation, so a slow one does not hold up other
> namespaces.

Instead of allocating a full 64K pppox_sock array, why not use a smaller 
hash table, like PPPoE does?

> The allocation is charged to the caller's memory cgroup and freed with
> kvfree_rcu() when the namespace goes away. bind() now reports -ENOMEM
> when the table cannot be allocated.
>
> del_chan() used to clear slot 0 for a socket that was never bound. It
> now only clears the slot that holds the socket.
>
> I led this work and used an AI coding assistant as a tool, including for
> research, coding and translation.
>
> Tested in a QEMU guest on the base commit of this patch, with KASAN and
> lockdep. Between the initial network namespace and one made by
> unshare(), cross-namespace delivery, -EBUSY and -EALREADY happen
> without this patch and do not happen with it (3 runs each). Conflicts
> inside one namespace still answer -EBUSY and -EALREADY. Eight threads
> doing the first bind() of a new namespace at once got eight different
> call ids in 300 of 300 namespaces (3 runs).
>
> Fixes: 00959ade36ac ("PPTP: PPP over IPv4 (Point-to-Point Tunneling Protocol)")
> Signed-off-by: soovwv <soovwv@gmail.com>

Please use your real name for your patch's author name and signed off:

"GeunSoo Son <soovwv@gmail.com>"

Best regards,

Qingfang

