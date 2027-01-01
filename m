Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795034;
	b=TuDw5VJHussJcx6YTBtP1NLO2nuvuQkga4jTMReDQDgQ/uarCcy5lvvoeZQsdNy6jbXV
	 ToVLsNSR+c3wJ1fKx03aJcU26QALfARGDJUHk7QzrDvO3XN0Nk4nhRymVJxtlqpexZ6+C
	 jcjhYHEajnGYwGEXvhsFEGSqvdl4/3kswk8Lv0DeHRO0ikxg5yKjs3vcSLKe8B+6vree2
	 89dy8xyLTctPch6YXb7jG4DugVo+N0BAzKamwm5NEkCCvYVEkWc/lASQjVafIHkc7Mluh
	 TRJUBp12Jdj5YQnO9K0MZzF0+YJAaM/1ujG3q8a24aMPBXEy0+HPbjo4XDb1cmSGQnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795034;
	h=DMARC-Filter:X-Envelope-To:X-Envelope-To:Received:X-Mizu-Trace-ID:
	 X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=UAVr+V9/as1yT03u0X0nAl/Tx+gG8P10o+XDonUd9+o=;
	b=pAv4xLDNvkeyvW1Dyx34bVXgy4RsAd9fb00Ci7dUY/d/1lA5J6SCgEgPdxiOxg7tQrVO
	 lgAOwkJcAzMm4IkI7ZyHWCYdW5dArCAW7gQQgosfWTQ2693ngwBc69VFwJ36oCWgvB+sb
	 +fRAZgFwm2pVep979831AjYGmBh9LrU0+xONCyUtQ+GQXvjRTT5D2RFtIj3rd0dWYvURm
	 Y8K5yY9zh9E9t1tHWvBA2B+p0ACJ7f1sI+WzWQWHMHHNeZBefoMxrltEo7eLsFyYYt059
	 pFHac1J7bXiwzBzqK2TwxZWdQ1PyZ2RkO/tCS2ikaqn2vRR6MaIoUsmCRcXwbnQ9QuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=95.215.58.163
Received: from out-163.mta1.migadu.com (out-163.mta1.migadu.com [95.215.58.163])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFF7606A684
	for <linux-ppp@vger.kernel.org>; Fri,  1 Jan 2027 09:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BFF7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: linux-ppp@vger.kernel.org
X-Envelope-To: linux-ppp@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 952b429a0f593a0e;
	Fri, 01 Jan 2027 09:17:05 +0000
X-Mizu-Trace-ID: 952b429a0f593a0e
X-Migadu-Flow: FLOW_OUT
Message-ID: <0a6778f3-85bb-44d9-916a-1eb6575c22b2@linux.dev>
Date: Fri, 1 Jan 2027 17:16:59 +0800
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
To: James Carlson <carlsonj@workingcode.com>, james@jamessawyer.co.uk,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Paul Mackerras <paulus@ozlabs.org>
Cc: linux-ppp@vger.kernel.org, netdev@vger.kernel.org,
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261229-ppp-mp-v2-0-1c8347fdf5d7@jamessawyer.co.uk>
 <8dd363a1-4b85-4033-b9f9-1ef0c0ea76ff@linux.dev>
 <a13e39a9-00ac-4cc7-aecb-69e5dbdd22e9@workingcode.com>
Content-Language: en-US
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <a13e39a9-00ac-4cc7-aecb-69e5dbdd22e9@workingcode.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

On 1/1/2027 3:07 AM, James Carlson wrote:
> On 12/30/26 4:09 AM, Qingfang Deng wrote:
>>>   drivers/net/ppp/ppp_generic.c | 16 ++++++++++++++++
>>>   1 file changed, 16 insertions(+)
>>
>> I don't think PPP Multilink has any active Linux users these days, as 
>> it was designed for slow serial links, not for modern networks.
>>
>> Given that it's outdated, unmaintained, and flawed, I'll consider 
>> removing it sometime later.
> 
> I'd agree with that. Though it's designed in a fairly general-purpose 
> way, the big motivator for multilink PPP was ISDN. The residential 
> version of ISDN ("Basic Rate ISDN" - BRI) had two 64kbps synchronous 
> channels that were just about perfect for multilink.
> 
> It's technically possible to do multilink PPP using other serial 
> connections, but it comes with issues that make it less advantageous. In 
> particular, any variance in delay between the links gets magnified by 
> reassembly and avoidance of reordering, which means that if you have 
> typical error-correcting modems in the way, it won't be pretty.
> 
> Given that ISDN carrying PPP (sync HDLC, V.120, V.110) has pretty much 
> run its course almost everywhere in the world -- I think plain old dial- 
> up is more common at this point -- I'd be surprised if anyone needs it 
> except for a very niche application. And even then, you might well be 
> better off with good OS support for parallel links at the network (IP) 
> layer rather than down in the data-link layer.
> 
> It had a good run.

Thank you for the information. The Linux ISDN subsystem was removed on 
Linux 7.1, which gives us a good reason to remove multilink PPP too.

Best regards,
Qingfang
