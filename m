Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212303;
	b=QcvmRNeQawT/afbX+caWRbhm6BMk8QOvycqoMXOT5poWqu0Cezt/XQNBLR9z+Ae0jL2Z
	 s7x3Cr2ulJbx5/oGEKCsiwjwfW6PVUB4p72uKOzu2Eel3MbeF91BpMbsxPCmLIgpA/oZA
	 GNErfG8lUx8c42w6l1POjagPpOQVGYTpiV7DT9/FaqmSwcSmt9oADoOlMo3aISeojFP1u
	 B3piWzAcIpR0igwsrUeURWB4JGZ1LpwanZXipXNwxAqg+AE82ccLM9bLztssbyfUkuaRT
	 kTJ2MKLLCitKOryw59yXy58DhGfN2rS4JSOMHN0eBuEnhW6I5M7Q7n/WOxAA4rn7MpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212303;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wr0Qowae9m9hb5wC+6p4D7cGwpe767JRf/WEfODaBQU=;
	b=C/W1V1z4uC14A4V3A0ROHyaOC78pN0iUZ62BipLWjCdnJAuATBU8LgGP+lmiOEUm8WGG
	 sUGorMVKZ9VZu0qCPBXhCuf9WadG2Se+YoDQPywSWUiaUdJI+/85nSNjHmQtMvAIR9ExG
	 cQl1mTpbAy6++/QU0d0KMFmfc3VIAoab8g9hD0ePN4Y77EX4gq0DAMRwaTNYWebV1SagP
	 +oCT6qEOjWJMKe6hPHT/VAfJB6VQAYscSS7nx2CtixmY1aQklkWoQiFVsZRSLmoqnMd94
	 /39KQDtgSx/LJwTdIuUsNlf/3Q99KLFwy4JLJgQRxC7wQTNSd1Rnt+LD+O0j6Yz6Gtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xA+vwHy3;
	arc=none smtp.remote-ip=91.218.175.14
Received: from mta0.migadu.com (out-14.mta0.migadu.com [91.218.175.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23DA3606A336
	for <linux-ppp@vger.kernel.org>; Mon, 14 Dec 2026 01:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23DA3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xA+vwHy3
X-Envelope-To: linux-ppp@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LTJ3NagnVZFJkDicJUMAHIF2xwGPhzhbYbL4gUq1sbA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797212300; v=1; x=1797817100;
 b=xA+vwHy3ffuPcdjbVQhG5rzQcYDIRAvWU6l+J6qHt+H9kANPxQI8GtAzrwyEB5sKeh+E2IVy
 A4Tbbas+25m20IiSK/OpkpzrFc7hsnQDWAVSzB6I86il6EoRU626vzAtjiMAQ/l2NU8wHD8aNcI
 eVeUEQxg3M14kyXZPkg7rMew=
X-Envelope-To: linux-ppp@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 55bc95235a3b4362;
	Mon, 14 Dec 2026 01:38:20 +0000
X-Mizu-Trace-ID: 55bc95235a3b4362
X-Migadu-Flow: FLOW_OUT
Message-ID: <470a28bf-3350-4149-8dc0-7be1b7b2928a@linux.dev>
Date: Mon, 14 Dec 2026 09:38:17 +0800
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
To: James Carlson <carlsonj@workingcode.com>, linux-ppp@vger.kernel.org
Cc: Paul Mackerras <paulus@ozlabs.org>, netdev@vger.kernel.org
References: <20261211040148.10675-1-qingfang.deng@linux.dev>
 <0242a22d-81e2-4711-b849-c73821792c7b@workingcode.com>
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <0242a22d-81e2-4711-b849-c73821792c7b@workingcode.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 2026/12/12 2:38, James Carlson wrote:
> [Trimmed list because I don't know who 90%+ of those copied are. Feel 
> free to forward this reply if you want or need to.]
>
> On 12/10/26 11:01 PM, Qingfang Deng wrote:
>> Retire the unmaintained codec on all architectures and remove its build,
>> configuration and documentation references. Keep the UAPI option
>> definitions and compressor registration interface for out-of-tree 
>> modules.
>
> This change looks good to me, both in intention and in actual 
> implementation. BSD Compress was more or less an academic exercise 
> when it came out - as far as I'm aware, it was there mostly because 
> there was an RFC and it was easy, and not because there was any 
> significant deployed support in the industry. (The only support 
> outside of pppd I knew about was with Annex terminal servers roughly 
> 30 years ago.)
>
> So removal is good, and leaving it in ccp.c so that ccp_test() takes 
> care of it makes sense to me, at least for now. Deflate might have a 
> little more traction, though, honestly, not much.
>
If you have no objections, please reply to the patch (add netdev mailing 
list netdev@vger.kernel.org) with your Reviewed-by or Acked-by tag. Thanks.

Kind regards,

Qingfang

