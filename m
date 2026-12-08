Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736516;
	b=0J8fcjvpZYY9YXSbK5MhhJgNE1B0+TNng71lhGfoYrO+0es2oHHy4tCkuUeD6bWdU5IT
	 /dIBaGZwmNXi2cBuhf0IYx7XXTcIn4AHxWmxTXFn183wI6W9qpPnoI204ubdI642nzUq1
	 80pJlxHPg1sz773KFF5bs/IW9zgapi+aaNYB4hfbVEe6vXOH59T9DEe1rk/2P8nAZQZB0
	 BHm8wr50bLyyI86hyaLLJtm5KdudIAFdykUVs7WkwXq8VBYqZOrmEB/2p9He/5n6mw+tC
	 f9obgJhmFrffE4A5fvMejXmeg2NAQ6OJNc3WbncbWEKFZL2mJwYX+fKnLaNJQyi/U7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OA5Inh4a6/jO/ok1aU1FDbM7MNfm1FVgd4dVkw/V1EU=;
	b=Pcntf6XfkujS8Wd0q/iDE1OvAS7osKeLavb1Bg1bP4xQ1vvxhiNZ9MTlA6wfGfz5DEd0
	 Y3F0/bYPZvy3R3LpqwFVTNaAY3eTTIpi9jcvGbWw6a8jEH6y1KvpLcz/HI3xQisYTu3e1
	 2GufFZ26U9XtiwEhWm9wErw24Z6qAdOhnblPLjha8dnfO/DvOtkCQR5pzTcLgUgUuCPN1
	 wqhWb5JmBaN2n1mqrvRQZ3HhjFY6/HM6r6nsifSEIqAl+LW9RMUATlAuh/k6hKUXpvtZu
	 WufcFOww9mJs8BXxdgts0UAs12mREowxLx0QprBVMPbQbVrlkYf6c6UMPYkCR0Xw9Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pvTcxQrB;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF54B606A330
	for <linux-ppp@vger.kernel.org>; Tue,  8 Dec 2026 13:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF54B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pvTcxQrB
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so6379829eec.1
        for <linux-ppp@vger.kernel.org>; Tue, 08 Dec 2026 05:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796736515; x=1797341315; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OA5Inh4a6/jO/ok1aU1FDbM7MNfm1FVgd4dVkw/V1EU=;
        b=pvTcxQrBjQMUkETGQ0LZygLH5XjK9zjspGJrid5aAncclCoNfgpT7mP8y6Ej13fsV+
         FwNftsGBv+Ih8XmeNNQrQGFGDxVXTQoKeUcwOtr6PQjKR7fiE1UUnDbOEZaalbP2eFej
         g7R4ZqrHowSxYmfQmSP0wZFXOSppuRP8tvj/iMJuV8prI8L1lclhdMw5cqOscag48VUz
         8ZLWH8VioO9HEJfbS6695S2V/0ZVIDeWW7YqHPKdAzwNwiz7x1yLa05EJR77XNztLcpC
         d+DoE8T1SHhPd8vDX3Ohk2bSh+M3AtoQWyO9WltuRvDSTqz8LdQ7O9Z2wDfiFNLdL4iS
         QYXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736515; x=1797341315;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OA5Inh4a6/jO/ok1aU1FDbM7MNfm1FVgd4dVkw/V1EU=;
        b=iTgiR6GGPYAZBo2I/5VehMACp+4RV5NYsY1EItQBmdYp2zUDRDu2A92dGSA9LHn3Wg
         KJkpz7OvsCnzZeejC5wxvhnX5kGuwgozwvAMSKY1XIubhSX04/m33aiFNoqSTZCaYud4
         OJ4sCRRAfbCcqgTsVJ8lbDSpU1cQd2g3PXU4cRnXfv45bHOvNV+GECvfuHJPUCEteOa3
         TYRL963D6D50e+0GEiJWYnm7hGMLLIR5a95GC/Bo3yOMU53Hg9fYwoOFs0/LE6tFUyBM
         zCnybOEgeuKCFGZSh8yM8OHJdtJ1oBmwSJ/cV77pf3ddBaVVecwEghyd2WQ9PmGEqsom
         qDhw==
X-Forwarded-Encrypted: i=1; AL+hErEUMs3Wlb8TF0bH7jRICJLruJFqHTXgc30q+BC0yY7FJfqWDANzsa4lLmVHxGCIm1W+maq60+I7Z94=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz7XtPJzhkLi6dnqKyrE7++0ofjX+59FW6iB1q6WkXmTqnk2QU
	O1lgRLrNWWrXb2+rb17fB1S2oFKVbKDCULM+k6+GwtPZJgLVi2WQabi8REErGLgA7eQ=
X-Gm-Gg: AZFdTZfz4ATO1lmrKgBTYhAfI8gNChlkidZDLo7Y1tWj2AVpGcu2FRM17+baUg4T1ok
	lwiZ3MdXRBLNF1Cf2N/61/Z8zjhUy5vRpUWgAl6eU8fhoCVsSlqqe4cQOimE8xFr9mM73JFOr/F
	HZwyTPnbGfCPLAM+AfSPCGmmissuS8yKABAOvP5zcPDq59AnzaoMLb2c2BVxZQPhP8FyI8jvJHh
	xkvJupX1XzzumlcM5drYGVGSPa5/8e4oHIEcYCbdwZ+UOsculVGhnOXF2+SGykhwAyoAz9ukoPP
	YqYSORS4YqS6gA+x3lxDqjEf1nHEMEDCppyPdy4HKYw6a1p4mYG8DEYr+U7OyThVRm11x6/YN55
	L4m9tapruuPB64EkBGX5vloZ5F28cHt+/ZMV4masXpExG1VmQ6oKY0XSIJjFQZ0a1Y3FeQZgiv0
	nlXq6XzkqZO+Su8OwHbv1yZZmlxzqcexmjyRX9mEUskNlHGuQzJQzisM7Fo97nX79t/SdUFfHp4
	cfP81vhSRdcY6H7bfhgN+vH3ej8H55bpREAy9RRyDBGXfpKm6VAfuMW3Bi3aRgNgpu1t8wiItQf
	BgTqpyaeu9qdvIas69Ib/p/aHqyEd4qHImNiODxpc36IV8t8oK1Usjr7yge9J4mq1cIDeR9GEZ7
	Qdhh7gRI0ffwe5kqKI0QUiOCUX5ulNtN2CEGPPFN9X2oumNM=
X-Received: by 2002:a05:7301:a0b:b0:387:5b34:9388 with SMTP id 5a478bee46e88-3875b34bf16mr13598985eec.40.1796736514616;
        Tue, 08 Dec 2026 05:28:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm53667657eec.27.2026.12.08.05.28.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:28:34 -0800 (PST)
Message-ID: <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
Date: Tue, 8 Dec 2026 06:28:32 -0700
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
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>,
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org,
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org,
 netdev@vger.kernel.org, linux-serial@vger.kernel.org,
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026120809-stubble-disloyal-f8c7@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 11:12 PM, Greg Kroah-Hartman wrote:
> On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
>> Hi,
>>
>> ttys have no way of being told that a single read or write shouldn't
>> block. IOCB_NOWAIT is never looked at, and the files don't set
>> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
>> io-wq or issues it inline once poll says the tty is ready, where it can
>> then sleep in io_uring_enter().
>>
>> Patches 1-2 are prep. The line discipline read and write ops get the
>> kiocb rather than the file, and the read op becomes an iov_iter based
>> one, which gets rid of the 64 byte bounce loop and the cookie
>> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
>> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
>> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
>> failing a nowait write with -EINTR because io_uring task work is
>> pending, and patch 6 adds a selftest for the io_uring case.
>>
>> One behavior change to note from patch 2: with VMIN above 64, a
>> non-canonical read no longer returns after the first 64 bytes.
> 
> So the goal here is to use io_uring for tty connections?  While that is
> cool, who actually needs this?  Are people doing lots of tty connections
> that they care about the overhead of a normal read/write?
> 
> Ok, as I write this, I guess cell modems would care as that's how cpus
> are tied to them for network data, but even then, the overall speeds
> seem quite low to require io_uring.

The goal is not specifically to use io_uring for tty connections, it's
to ensure that the kernel drivers are sane and predictable and allow the
use of proper nonblocking IO for any device type, really. We have a long
history of shitty and unreliable nonblock semantics, and let's not get
into the historical mistake that is O_NONBLOCK!

And while tty and model speeds are obviously low, there's no need to
equate io_uring usage with only being for the fastest and lowest of
lateancies. While it does do that, it's also just a generic async
interface that you should be able to use across any file type,
predictably.

I sent out 11 short series for this, with the hopes of closing all of
these gaps once and for all.

> Anyway, sashiko turned up a few issues, if you want to address them?

For sure, I'll take a look at them.

-- 
Jens Axboe
