Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.78.21.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014322;
	b=S4otrcxZ2ZQw+WoB1pEnrWrsDdQzFyupDYUgLxmodY0l696k0skYGWr8b64v22K5+Kk0
	 6uLZ2lxntP0fPABOr7ZOC7jSbkDWrSRFNjoJN7nzTm3eKGJI1W6798tn7/AIVUdMtiLIF
	 7I6HymRjASb6zr1NED8rDyqX8QtTK4GzhxlWYa25Hola9HHMO+TwbKZL7eMzfYbdME6RQ
	 UQdTq4kF10hxms+Y4Z0hiOxmeF8vaYMegPrgALi1XBUWEl4kXkKMmyaNMzLA5AC8Qcaf3
	 8Z2roD76TABI0DND6TTKaiK7nk6HGwSGc7rPYQG+RuXVQXtwS8TBbZ3HiOOu7xJFhhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014322;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=p2FYdyxy4t33F9AaxCKN1J4ft1DybGisOzVGPMsXuhM=;
	b=dLiS7yZafeug5m+ZKb3b0U6X7g2H1rlwxySnC2JrS1zeIUwWluvp8xaS2eA17Jl7nGlX
	 cwzkhJzmOivCgmbJ4ZULSY6J67NTWCA+NzzDhXqbTRp0FtDqMmX2S8JMTFYZLOC9G0Ost
	 J+8L3KmBPJT0oibCqiTE1WOvx6ADLNaq5DTehHVtP2jbiBU9spxEZ8bP/KOqjKub7xjun
	 39ROtvEppZi/cTXBsjEXpvUBDzWwz6j3vg2o+QeW6prhjK9gs0Tu6rsEJVwoOF22jcvzA
	 gi954wmXCk2ecO1t9HhrFzA3cDT89atvfgWpJqzIjmlBahSDzh/UId09IFpCcrXwa4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=workingcode.com;
	spf=pass smtp.mailfrom=workingcode.com;
	arc=none smtp.remote-ip=50.78.21.49
Received: from carlson.workingcode.com (carlson.workingcode.com [50.78.21.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F38606A31D
	for <linux-ppp@vger.kernel.org>; Fri, 11 Dec 2026 18:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=workingcode.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=workingcode.com
Received: from [192.168.254.12] (ryzen.workingcode.com [192.168.254.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by carlson.workingcode.com (Postfix) with ESMTPSA id AA7591E200BB;
	Fri, 11 Dec 2026 13:38:32 -0500 (EST)
Message-ID: <0242a22d-81e2-4711-b849-c73821792c7b@workingcode.com>
Date: Fri, 11 Dec 2026 13:38:31 -0500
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
Subject: Re: [PATCH net-next v2] ppp: retire BSD-Compress
To: Qingfang Deng <qingfang.deng@linux.dev>, linux-ppp@vger.kernel.org
Cc: Paul Mackerras <paulus@ozlabs.org>
References: <20261211040148.10675-1-qingfang.deng@linux.dev>
Content-Language: en-US
From: James Carlson <carlsonj@workingcode.com>
In-Reply-To: <20261211040148.10675-1-qingfang.deng@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

[Trimmed list because I don't know who 90%+ of those copied are. Feel 
free to forward this reply if you want or need to.]

On 12/10/26 11:01 PM, Qingfang Deng wrote:
> Retire the unmaintained codec on all architectures and remove its build,
> configuration and documentation references. Keep the UAPI option
> definitions and compressor registration interface for out-of-tree modules.

This change looks good to me, both in intention and in actual 
implementation. BSD Compress was more or less an academic exercise when 
it came out - as far as I'm aware, it was there mostly because there was 
an RFC and it was easy, and not because there was any significant 
deployed support in the industry. (The only support outside of pppd I 
knew about was with Annex terminal servers roughly 30 years ago.)

So removal is good, and leaving it in ccp.c so that ccp_test() takes 
care of it makes sense to me, at least for now. Deflate might have a 
little more traction, though, honestly, not much.

-- 
James Carlson     42.703N 71.076W FN42lq08    <carlsonj@workingcode.com>
