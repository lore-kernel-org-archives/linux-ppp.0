Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336447;
	b=HQXg+a05lGefJ5mUbGs7B2wtCfB3QFvYrmTlcTp2gN3NRtATLbhmYA+S6sJHYoa6LYM9
	 ZPVU6Jkpm8/BiLVj38BkLRT/+Kh9GH7abNBxFCBjiydnb8eQbq0PYxFkhGpTQWPdhU7ht
	 nLm+s7AW18u9RrzlYoH/lalpyKdfE8Dgh5tXDMcDRc8RpYbRy3RysoOrP7srM4MQqGBl7
	 zTcVR12cly0m7OuV4dPU2mG49/L/O3tCHnES65vfuUKSqMFKrQLQcfqfaA/mnid0bdAzD
	 ETjFsOCGqxbJnZJMmMUS9wKcmyFU+ZcucnCZVySoGr1KNwwoHGpyjCZFHqEzFX77vtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
	b=XnjgkS1GOKtFvZ/XRVVg9++OI20WaojgR53rOuoTN9pWKhuut7/+kqBLilg4DTFave4D
	 XjpubuUjtjbdplTe+Yyehy4hb5JqWhkUAuLup3tWGs8eKUE+YB7oSf7sZo/D28YZoo/yx
	 KxVju4b7JXy2YWAIRpNqKduxlWyNLAzdd4ApIZNpkF6Nrnju5/AtUMw5KXlSWASefhAvw
	 YvZbL4qxhBoJuO5S5cRi3PUdPd3n+biczLJR7o2uXwe8vkXblxhKoUVZ8RBSDiawS4Yml
	 rYNbsaC6n7EBTWDWqhAUTrBmUnFBrFRKBDJTLznX9sSGLm7mEMCDtmvNDnuU8CRO6SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=juxai4V1;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61FC606A322
	for <linux-ppp@vger.kernel.org>; Tue, 15 Dec 2026 12:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A61FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=juxai4V1
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f01f296937so5113175ad.3
        for <linux-ppp@vger.kernel.org>; Tue, 15 Dec 2026 04:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797336446; x=1797941246; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
        b=juxai4V1NXRiDvUAxt4vZE4mEtgtvZZszhpzOIXtpwixCtKnSY6pKmYjQBGyJ9F83O
         YOUreuApzmmfUed7FRNfb+OifijNOPbSY0/WQJjae7Otu2xmcCQt0xEh2D/5lA1XBlIb
         JSwRHs1AyGJaLCVcxgMTnzvp99Wqh41WGIkJIEdbLUSBfLPVVXBJr6n3PtR7rOEsc7zS
         r4eKwi1sZ3KgHrTw4/cwov5CAmilMXYYS4Cv6Edu8+wfK3PvpXLJcKVoETbDqFdU1jhh
         zS5z7aXMdbVViIYq6dttDhYqBDTDb1UoEeCzahztkmih/OPSQb402cNo6YJfKuoBaEk7
         YFdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336446; x=1797941246;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IfGqqKzy75qfbr0X0ss9p9oC8JTgHW08HCnLx3oI1Fs=;
        b=tNZKLASpaaHb0EdvK/c/YjNtv4UQ/0f2udoYQwccKSFCv/rkcYMwcZwldnW+dCZIw1
         ly7Hh1ZljD5Wacjxi4rvz7NF1QOSo48zoiIlF4t4GIThPNALk59rBVkcmT4kKQTpfcoc
         boiKMDF+0DaKjoOiO74hrkzgxAPidrjdWBSlqVWz9rQ7Y+elwKYjYNxW7SRSfXnums+5
         yXJDCfJScZ0wwA0/v7FecXhAHW/TI3jb9U0xhMu0f/oZjWZhYNO/SDtCHgMwF0TgSs3T
         HRjapebq9YuZvpNkbiPk514djcYjQ3b678sCn4/2/ZFBnaT2I37IfpcNT/PkLNeYQFSz
         XjXA==
X-Forwarded-Encrypted: i=1; AL+hErEMkgjU/8n4S54EdoHlDqc3yFT0CdZVSVlZ1jzlOlT/h5C/00dfoiryWlpOWCMhn6qP5/hEP7/PDIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqbvTxnY6Vj4u2HBjeTChBmmESzJuExGjQdi2MDSiysQSYanYh
	T/Syv4GlCWj/3+e+PtQp/t/UfK9/F8TBogdCR0TdD5QtFETjA7gATM77MIDAM00v/C4=
X-Gm-Gg: AZFdTZfUCvp6aH90ntXEaIP5FQ0y6/HXMka+bjmdoRs04uSzxfqlfTzHhpuV3olNtjm
	aD0Wo+PBdrfIsoIwGFDuA3GqF+omFFZFiLQvoSx1V1cd6cq3R00BRkK76B8+0GsES+/sfVq44kX
	8X2fVpNFlOUYpY6XPjIWLoguevF7HNNq33aPOedwQgKxSf3tP8FLia8QKFmP7/8OQoMjAItrswP
	LIoD9nTP8GxaMBIJoFFFwNkohSRQ1jOlhfcPJvNus4MnbwYskPyW0KCKVsT7SzVu/pmfJvSiQrO
	DsZ6RNUbcGJZ3k3SPOyfkC4CEVQYLsPVAR5NRzsNSGjO2sd7o9CNWo51c4E7rIFi5WXlUbwN98w
	yKZfFGavXl6ge+tf9yial95RAuidKz6N/tkO1rgBcc3G9HZklKBJi9hrFA5hhQp5303ql3OVyH2
	4NSbBHKnUIfOYtMYblURMkHarLZ4RtSEoMiO+RwifYWXyWTnZ2iosLSI/6sNrT0mRpxQX6n/k5D
	HmEwaeyVzAd57jON55aESBKpqEvsI7+AHoROTshtpKxP3BzZEaWL5GFBKJOSEfdTY/iawrOYY7c
	V7PCXnMDZEi2yTjuFzuMaF9lSoY7EugDk1G8dsM9nZD88PU/XkxOb/A4HgaWYzb91PggJnLjzIs
	CWeu92ZQCTPuH1janLuadEc6N4mPwssuhR34FajN32d8cMML4
X-Received: by 2002:a17:903:3245:b0:2f0:4f8d:377a with SMTP id d9443c01a7336-2f504803b67mr19050295ad.34.1797336445941;
        Tue, 15 Dec 2026 04:07:25 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a2d55asm17205835ad.25.2026.12.15.04.07.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:07:25 -0800 (PST)
Message-ID: <e9363a74-b2f0-435f-bf07-0edd9d0f0b0a@kernel.dk>
Date: Tue, 15 Dec 2026 05:07:23 -0700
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
Subject: Re: [PATCH v3 0/6] tty: support IOCB_NOWAIT for reads and writes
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
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
 <2026121550-glowworm-masculine-b9d5@gregkh>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <2026121550-glowworm-masculine-b9d5@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 3:39 AM, Greg Kroah-Hartman wrote:
> On Mon, Dec 14, 2026 at 04:56:24PM -0700, Jens Axboe wrote:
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
>>
>> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> 
> I've applied these now, thanks!  Let's see if testing has any problems,
> and if you want to address the sashiko comments, feel free to send
> follow-on patches.

Thanks! I'll go over the emails and see if anything warrants a followup
fix, and if so, send that out.

-- 
Jens Axboe
