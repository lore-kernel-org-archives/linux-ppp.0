Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635472;
	b=slSCdk90jivADzvmQjqksXSjOgkRJPn7ZoKCJC2PD7J+z0xnR5ucQ5I5lXlBDnzgj28a
	 cRLrSj75etxkrOAVyyFI/APaXoy64iBZtaN0HRvUJNmAp48u1HPZt+qmFX8dqFmo93WRo
	 yR3QJN4BhusD4DmJe9TqLk6VOVqKy3hgpyCvn7X+EraTQcMCfV0f5YUBJyua9LafwLuyt
	 KovFt/0icjY0ebLCjH3c+JxDjwkw/HzQyqC+fxeTf2jm0e7YUt61QZPkLyaY8eIMyMIJh
	 XxUzK+C+DLzlc/39s384D2kaxPlXWA4cS45NOpms62x6r8dcInOplH64cGxJpGt3CUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635472;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=plB/qw894KbN23y1882rpniqs2UpPBZxwxUwqLtKZO8=;
	b=SN3i+59Ve+o48wPzRRFLRKBrx/XjJUGSFFHH7j0BpaPp1+fXXtIipK+tOVzkjB4Ci8lw
	 pLNRQ5FfoDbVAMWtAnsRbRMXRYvWX7Ql7JeMbg0fNKDCrxtOQPUIkwkX+41BihGWqqym0
	 Ln02xK8UzAcpg4eQ/PpQN+BYiw/ugHw0waW0EmGC8hARhfS8hoZ/g5+r2LnU7koTWKRDI
	 fOcJIrpPslpVkTWn5I/8wpIud4VE0k4GULgz3u8nNCL/hYQEZUfNCl4xZqqEiMPgYJRM3
	 sg8F7UFFX2ekFrk4YTMqZoPwtQlCW1D3/oKOTvAGBbrvLkxqlv0iepUxGUeTDotK09w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wcmd8EIk;
	arc=none smtp.remote-ip=95.215.58.13
Received: from out-13.mta1.migadu.com (out-13.mta1.migadu.com [95.215.58.13])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7103E606A68B
	for <linux-ppp@vger.kernel.org>; Wed, 30 Dec 2026 12:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7103E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wcmd8EIk
X-Envelope-To: linux-ppp@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=EjkNldOSDj/k1FAjulHtVqfMJPHshw6E9e0t/6ZXWzQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798635469; v=1; x=1799240269;
 b=wcmd8EIkoCTj1tTkjNrFOd5nwmq8iDDSRJRL2GvbQVfAsy4Smiwytd2yW//qaLRYR1ttaGkm
 7eCAMOCmXi+REWn3Dzklu+KzhnRP6WRSfb4udZBh0nglJbG1A5K3lIeJlTCUKuJmIy4/rQH5Q9g
 LY5nCde6o4pgRVgiXDPl4yz0=
X-Envelope-To: linux-ppp@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 981409863c0a337a;
	Wed, 30 Dec 2026 12:57:49 +0000
X-Mizu-Trace-ID: 981409863c0a337a
X-Migadu-Flow: FLOW_OUT
Message-ID: <986f06d7-e04c-44b7-b526-33bd19e6bd63@linux.dev>
Date: Wed, 30 Dec 2026 20:57:43 +0800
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
To: James Sawyer <jamessawyer@outlook.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Paul Mackerras <paulus@ozlabs.org>,
 "linux-ppp@vger.kernel.org" <linux-ppp@vger.kernel.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>,
 Sashiko <sashiko-bot@kernel.org>, James Carlson <carlsonj@workingcode.com>
References: <20261229-ppp-mp-v2-0-1c8347fdf5d7@jamessawyer.co.uk>
 <8dd363a1-4b85-4033-b9f9-1ef0c0ea76ff@linux.dev>
 <DU4P194MB2971A02F3E4C46B7C7E57B3EA720A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
Content-Language: en-US
From: Qingfang Deng <qingfang.deng@linux.dev>
In-Reply-To: <DU4P194MB2971A02F3E4C46B7C7E57B3EA720A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/30/2026 6:38 PM, James Sawyer wrote:
> Hi Qingfang,
> 
> On Wed, 30 Dec 2026 17:09:27 +0800, Qingfang Deng wrote:
>> Given that it's outdated, unmaintained, and flawed, I'll consider
>> removing it sometime later.
> 
> I have no objection to removing it. I don't use multilink, and I don't
> know of anyone who does.
> 
> I would still like these two fixes to go in first. A PPP peer can panic
> the machine with either bug once multilink has been negotiated, and
> stable kernels will keep the code after it is removed from mainline. The
> fixes add 16 lines and are tagged for stable.
> 
> Do you see a problem with the patches themselves?

No. I agree that the fixes should go into the net branch.

Kind regards,
Qingfang
