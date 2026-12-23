Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028583;
	b=Q4jP1bdO2bprLuzZsImZWTqh9+F5mM2zLMaycwlBKZ7+LdeeDF2ysNnrHzZLl4imrxpH
	 vibc98yMTypPlX8ThC3F8rf0On+nRMyfZetDkhwORdFNRjAu6OTMp/GcPsD7brWSPDJTA
	 HxT50Tq24A/q//BXknCeoCfX/p9vSqvRVZlo2IMSj+89UdU3xCl4Os1subRi84Nd3VMvp
	 ATJY2JbqYk+tmlIofUzdvoROJTd4xRr2wTUc8IG0CQpooYKP13LMlADcIR5tBzMK6LlVd
	 EZxUAj3TfMH7gO8Iv3sXo6qMWVb7Sl4M2M81ixkiHXcAK8M6rGQPDsVRwXsyJVohk0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028583;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UabMwh0Yw29aYUJycgq70BNFZyxsmvkOO1eksDlAx0c=;
	b=B9aLpyOKs1z6GEtq3TY+gAGhwvNMEiv2K623I6wYBb/UKgqL4BMwM4COkYQcJ+HZSP48
	 4VmRfM3ZIMHW9H3OuK3Mhphxx7AzT1VAMJQD9DlZwvylx9QHJuWptECrsqvBlusTjJPBA
	 7kUeLxerv1jf+TD8sKGpVs+5DecCp8liN36MqHdjX9W8u3azhcWM/Y/CyJs9yCql+97jE
	 cEmMlwDvnfc4jfNfMUK5qAYKfTfGScyVxo9LxkhpSV4vxs9t+qsG6zn3CRbHhcb/RqCi7
	 xhy49+Ov6E/GmOYYuamnxPOrJi7vOYdxbSRhPqDOokfWHzNP5kPzy7F8imEdUuonqjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="NcS/Bp0e";
	arc=none smtp.remote-ip=95.215.58.247
Received: from mta1.migadu.com (out-247.mta1.migadu.com [95.215.58.247])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBD4606A338
	for <linux-ppp@vger.kernel.org>; Wed, 23 Dec 2026 12:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FBD4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NcS/Bp0e
X-Envelope-To: linux-ppp@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=p+hEbJ3+2z+/BfxcHFkF6yC9/WjCF/wGEGKQ8FOp5Ww=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798028580; v=1; x=1798633380;
 b=NcS/Bp0ege54q5PoGQ3UomNJ1qoEZvFCtquaEox5ph1ZwZBeD9bi/DW5owtxfNZjfKC40GVq
 U5qqbrJNSCBxauPfgkTUDV6/HNH8si20dZfLWNntVQ6/4ObrEPvIjRb1hsJzPVmY6PbkcBbvov6
 8+F6BAidSG8MyV8WlEPCgjis=
X-Envelope-To: linux-ppp@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ea8004a8c8371a88;
	Wed, 23 Dec 2026 12:23:00 +0000
X-Mizu-Trace-ID: ea8004a8c8371a88
X-Migadu-Flow: FLOW_OUT
Message-ID: <cd5651be-ec66-477a-b2db-555b017a538f@linux.dev>
Date: Wed, 23 Dec 2026 20:22:55 +0800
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
To: soovwv <soovwv@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, linux-ppp@vger.kernel.org
References: <20261223085511.72263-1-soovwv@gmail.com>
 <77985c5d-e6af-45c0-bf49-b485b2dfe90f@linux.dev>
 <CAHt6fQP_=JfxgY6Q7teuLkPkmBCLfaF_6Rq4yXTqSsyrUMpqPw@mail.gmail.com>
Content-Language: en-US
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <CAHt6fQP_=JfxgY6Q7teuLkPkmBCLfaF_6Rq4yXTqSsyrUMpqPw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/23/2026 8:08 PM, soovwv wrote:
> Hi Qingfang,
> 
> Thank you for the review and the suggestion.
> 
>> Instead of allocating a full 64K pppox_sock array, why not use a smaller
>> hash table, like PPPoE does?
> 
> I agree the full array should go. I tried your suggestion with a
> 256-bucket hash table per namespace, and it also fixes the bug. One
> difference from PPPoE is that PPTP also has to pick a free call id when
> bind() is given 0, and in my tests that got much slower as the table
> filled up.
> 
> I also tried a per-namespace xarray. Its speed stayed close to the
> unpatched driver, and the change was smaller than with the hash table.
> What do you think about using an xarray for v2? If you prefer the hash
> table, I am happy to go with that.

Sure, go with it. It's better to keep the code change small.

Best regards,
Qingfang



