Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621778;
	b=q1KDOO0kqV7cjISwispZzJeY0w4mjx+RzBgHiJuBRCKxfZIJjDiclkddyxOBOlXnsjRT
	 s0vWZ/2mu3J/fMtlF4GEaMGrXlct6crflshIxQX6KBbc0DLrxz+OnqV/rzl0AtELvWRdT
	 AmwksWb3AnncC3XedUYp+2mHUQ+3AStuQxyA+3WXS2yC+plgvXHJJqcfagKt1PiEixAJs
	 7i5Vv+D/qDsvnWCMZ41y5Wnizz9O/RSjpQjk9tgOYjF6zVMXzRJW/5Q3IEjnA5zDqyibk
	 ROciB4FqyOQ1lrg9ZL1NWCPx02FWCn8bRWSSZvrqxHud9HqU6UUlW7dYIbbKbMKdFyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621778;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8vLuLRYgptbdYxt9W9r+rdTzK23JoCzbDzGLu/hl/B0=;
	b=UhOVJp1ZFNur+TiX4Zskkh+iWgtiFhKyVU4kJCxA7Roenx0Q1JVY11ex9AzVC2xKXqT9
	 NzjbLskkxQ/mpvkjXR9JUXXfBZ/8jIOdhUbRanMXRve1NKzd5HfZpqSQyJn0zrU9PkD4a
	 z++uiiz1bvk/cKY2bojWlHYDI1tHQprTp3nKuxk5uZnkDh35FzqKpG+tUbm3WSZo3rWDl
	 Xm/OuvYk+jwuJ6TJntj2CyxTX/3gBBmIjY+tTdpyx6nCe+SGHviSTOYugldFFCHn/2/Bw
	 6L+65MeCovPrISO8jTOv/RU7Xj06kganlW6YKHy64HOyH/A0rI4F1whZyVpeP7/hagg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UH0Z0GcN;
	arc=none smtp.remote-ip=95.215.58.27
Received: from out-27.mta1.migadu.com (out-27.mta1.migadu.com [95.215.58.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C72A4606A682
	for <linux-ppp@vger.kernel.org>; Wed, 30 Dec 2026 09:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C72A4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UH0Z0GcN
X-Envelope-To: linux-ppp@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=IMe9c/CypjTlyiucH7Frb5Gl3NSK9+qzNo9cFzOAMUE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798621775; v=1; x=1799226575;
 b=UH0Z0GcNriiKqAq+nn7OrjzE8V3ya3ATKmD2qL5pHqBmga5zlvo50RFyvy24GtlT5qVUbdn6
 JYQ9SombpSDGGFP8crLarsJoxwCYIDuISDsDFdjanM9jZ1Zwn2tvAVRn6UWMrHAVSp4qqLutdPn
 J0ynVuaw73DvIW38O0fjXuSg=
X-Envelope-To: linux-ppp@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2ea87c39772f475a;
	Wed, 30 Dec 2026 09:09:35 +0000
X-Mizu-Trace-ID: 2ea87c39772f475a
X-Migadu-Flow: FLOW_OUT
Message-ID: <8dd363a1-4b85-4033-b9f9-1ef0c0ea76ff@linux.dev>
Date: Wed, 30 Dec 2026 17:09:27 +0800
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
Subject: Re: [PATCH net v2 0/2] ppp: fix two multilink reassembly bugs
To: james@jamessawyer.co.uk, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Paul Mackerras <paulus@ozlabs.org>
Cc: linux-ppp@vger.kernel.org, netdev@vger.kernel.org,
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 James Carlson <carlsonj@workingcode.com>
References: <20261229-ppp-mp-v2-0-1c8347fdf5d7@jamessawyer.co.uk>
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <20261229-ppp-mp-v2-0-1c8347fdf5d7@jamessawyer.co.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 2026/12/29 22:43, James Sawyer via B4 Relay wrote:
> Patch 1 fixes a kernel panic when a multilink fragment arrives in an outer
> packet that was reassembled by IP defragmentation. Patch 2 fixes a
> use-after-free that Sashiko found while reviewing v1.
>
> Tested on v7.4 with KASAN, using network namespaces in one VM. Fragment
> list support was turned off on the outgoing veth device, because veth has
> it and physical NICs generally do not. PPTP and L2TPv3 use the same
> receive path but were not tested.
>
> The PPP peer can trigger both bugs. The reproducers are available to
> maintainers on request.
>
> ---
> Changes in v2:
> - Patch 1: move the check after the test for old sequence numbers, and
>    skip frames that hold a complete packet (Sashiko).
> - Patch 1: unclone or linearize, not both, and unclone only first
>    fragments (Sashiko).
> - Patch 2: new, for a use-after-free that was there before (Sashiko).
> - Link to v1: https://patch.msgid.link/20261224-ppp-mp-v1-1-87254b45932a@jamessawyer.co.uk
>
> ---
> James Sawyer (2):
>        ppp: do not overwrite the frag_list of multilink fragments
>        ppp: fix use-after-free of the multilink queue head
>
>   drivers/net/ppp/ppp_generic.c | 16 ++++++++++++++++
>   1 file changed, 16 insertions(+)

I don't think PPP Multilink has any active Linux users these days, as it 
was designed for slow serial links, not for modern networks.

Given that it's outdated, unmaintained, and flawed, I'll consider 
removing it sometime later.

