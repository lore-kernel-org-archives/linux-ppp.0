Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796713419;
	b=EPUvmqrxrmt8BO1uYCYtwHGuexs3iiPke5jUyt4USJiPX9QYzxRvi8O0kpUY9VPgr1lZ
	 a93v4pF+BcUw2M0O5vCBtNgjnZeRmQSiGJUd+NDjQuHv2HozDVgSj5c+9LtMz4crnhV/p
	 3PR8SeMUbe23jak13keR/UsV809NaMpEaxIgBzALP30u8eRl2nG3vLQGZOro/J0uDpO21
	 VnhKT2/r0TmaEKIjuYgICGwZ7K6OqDlUebn8J6How+HO68pB6MGz+lMueDicGv0Ak2wyb
	 F8+Z4PSSBDRZSrr97OZxj8JUHUcVZ+Vst6gdzlYdJY+ibQSOOgdxoVerNsW6PdY3wKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
	b=ecjase6O1GjqIwWyntRqbQWAZfkcLFI3C7oOB3XvMZ8Nh8u4u4Esstwq9aCrD/pDQsX6
	 2dKfMX4fGVsE0A2MfxfXbcDzZUV6Hcp5VdyINqu1EjvOIAeeBXR697j6eSLewDvZLeZS3
	 6bRhrUvfFcYKrf65NLq/Mzm1+/Nbnsx4W6kXw7xVi2XUzsrOiEfQTTEFndhJz0EB6ED1f
	 vyxY/hXeSijcCA/DK8Zj6qdkXvKRYA1xGb9+1fRu1XBW+v8Z6RtjSk+5Gh+J6OnK7DVC8
	 mCxesXk0fLj0VpNdvR4QIupfQwOqXbhdAbBbTx0ZoqmuQWvtX5YVxUP7xbwC4p1X+GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbefjB+S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED44606A334
	for <linux-ppp@vger.kernel.org>; Tue,  8 Dec 2026 07:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED44606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbefjB+S
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-99e1408dc59so1854693241.0
        for <linux-ppp@vger.kernel.org>; Mon, 07 Dec 2026 23:03:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796713418; cv=none;
        d=google.com; s=arc-20260327;
        b=kNW4C5GqpfzxHUcEZjnHv526SzlM3d42JSykqkj4hl5tEK4RRS0Tfcb9U2Uejw4fpA
         d6L07JZXcjpgdPt1Q2TyfVjQFgX2aiBPm5F19ea3n8y4urQdFO7eEl7mNKVtMVBiGOJu
         6FHu1dzmGfQQOsyEkigge0VhTO93qVHIvR2vrK/RTSGUCXx8GUYzNFCxZPkNWNhlcdoF
         BgKh5OVppAPMd0ZxaLw7QOfV4vpO1YpW7Z/6HIK9mwjiSNXyIVDzaceykWR5HTctdQr0
         HsrWA4FSn/l6dDgXVW3CPe2+jZYm3ES9B0y/uSVYm/x0lBteyaawU1Rjk6bT+ODmYG8Z
         XC6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        fh=4YmTOIaNhHr2rwipFVP+uBR0NaTFUmES32iOe+xXazI=;
        b=pmDX3dohWcE/z3/wwpc5kJVPegz554CpSeZCX2xOLo/cARNrsqpIEHTEbHG/HuLIcK
         1Xa8cWWbSlbxbrjWt9VvqM9rKsrsiezEIauxWi0BNdgmAEfJS7FnmpajlbIZHwvEnNR0
         9skgiuHXIpXX2Jbg0OFmj4GbjVIyNFQMY1I7qymgOj3fPTBlrDO0ONtOKBNF/5VM3tF3
         SvbhV+Hqahq7vqVwPEr4b+/tRH8OaaLzhgkJ20Ss1TN1PVCtZLaA6cFFAMpkrxHWj06/
         P11917IAN+QechEfBRoFdUzzidrTxgvpCXS7QWg4YgIZotdf0f4BiyKog21k1G7Rv99K
         J9xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796713418; x=1797318218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        b=nbefjB+SbDOT1GAmfYL2m7oGMDrGdJGistV88WO1ImrTKFDxnMkt1nZKhPTIdyjZ0P
         V312djjVarGUHXCZSvRG1CALPVCCMAZ8sbJ/2p8cu+LPxI6ewKiAnW+wMUcWQ4lrPOTp
         UYFBwYVYLR1jq6A6yIyE+wZA8oxbAjd7jNC3kVQjjrtec8OZQPeyi+rUn6XVJOyLxDk+
         DMjrhIaMO2yGVDecL3zvuko993n+VEAymGzRFkwtRAR+mOVins3bMZD+Cg/tjGeZcAcg
         g0Gq4tnG118TJUMb7h4u+kmXqxv8JkYqP6FJ7KyJSgBZ4fvx3ugAqzg7IWxsMMJKI+dD
         yKgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796713418; x=1797318218;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=huKJAnKu0pj33iFAs3hnYKK+zyIK7g/F+exZReIj4ew=;
        b=QobVmeNv8mIpY/0fCtkNp/nlGqfBPHh/uGWpKBEahZ/gwg47UWLSYHoW0L93ISPJB0
         XOmU5ZGoMMgvgEsKup0JiSBWaHySojZixtfHDU8e5ep2v2BUQ7bHTu0PRD4x2Y1DrSE+
         wkcAzix3i2N1C+X/ZtSovAM+Q9icOy1aJnzFqogY7WXfqQNnivcvtMZullxKdB3pu8oE
         a9O96cdqPm+rgTPYkdxDJTaG0rFck4JIX7+8rBRVLSNEpnr45OgeAfvy/VVuFdluqJfS
         yjDJK9FJz2CW/qZjOKdoChlsFBUr3w6B2XjPQYTxgG5dEdDPg4TQJYF/DRP5OFxUABH5
         iHUA==
X-Forwarded-Encrypted: i=1; AL+hErGgnlh9OzoEkM/U3sZNsztHV6ktFM4kU9fB/eOG9PvoSvyuJ2VCebO6OGcme//5lJo5xq1468Uoi7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvLCALXio2NhJl0OQcj54hrqM0odHeWvJXQllgKGgX7HOaRhS2
	JWOAPSPzEK8uzjjUAWewxQrPWvbIEAmRBOabxscMnvx9kHC2E6JQI9N6XwRZ4sPCRgRQSl/sK8V
	fuehxxddXiKdL6ty28ByqMJLBGEeXAnI=
X-Gm-Gg: AZFdTZe4iik0duLtKGB70KTlNmkkRZrUEFOXTQmGx73KIl4JqywBisgRAtTkBTqfyjB
	GB6wBSNXm7trhlcSN0xPY8sPWh3JvziqVmMLZbEO1QEAkNSU3gMeZ9FaAnr3TYOsH6aORIdqJF3
	0LCXlTOlE+o6aBkR01cBok7S3YXikk2L/72OicSt6qfsP/8Agv33r6z45aAWI3dT69VLN4glfyC
	m5Smjrpv+DZqpbm6zXMXZhaKBL6PDiSEktC4Rn3HzPeV5D/qRsqjr3HLHy7R2ZCIUV0UjfKHFTC
	ReXIFr2Uid/UzLicDadnU3pIIaDxQHKt4nUEAC9ghZI6XkYgvoviFUrWS0ESE5AF/a8rwkfLBR6
	3Fm+RabqeVOobw59WpIHtEBQN1Fihw7bEx/QlUJ7TvXDWIAiWcBXP8jYv4VXDWiVBRgpymetBc/
	fV2t7KIW6MzEOqa5a0h1cHXyWnA4/eJYmnerqNVpiqJ1C33fKgz7atWOydJn3Jb3tH56baJYi8o
	HxpfbHkf5lhSvsm/1u0TeV18Y3pRCE=
X-Received: by 2002:a05:6102:54a4:b0:7db:385e:c68 with SMTP id
 ada2fe7eead31-7db385e1d2cmr822749137.14.1796713417681; Mon, 07 Dec 2026
 23:03:37 -0800 (PST)
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <2026120809-stubble-disloyal-f8c7@gregkh> <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
 <2026120814-veggie-reactor-9c49@gregkh>
In-Reply-To: <2026120814-veggie-reactor-9c49@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 00:03:26 -0700
X-Gm-Features: Aa3M54oUYgZuaYtmj9qcZXZtHJA4XHDmDNx8eNd_8LyK-IfozMxlaP01DjuNB3E
Message-ID: <CADvTj4ohVR6ZLnJobKhv8uCP7b18o2oPVN+RF5FveaDG=4veqg@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, David Heidelberg <david@ixit.cz>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-bluetooth@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
	oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:43=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 07, 2026 at 11:30:35PM -0700, James Hilliard wrote:
> > On Mon, Dec 7, 2026 at 11:13=E2=80=AFPM Greg Kroah-Hartman
> > <gregkh@linuxfoundation.org> wrote:
> > >
> > > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > > > Hi,
> > > >
> > > > ttys have no way of being told that a single read or write shouldn'=
t
> > > > block. IOCB_NOWAIT is never looked at, and the files don't set
> > > > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO =
to
> > > > io-wq or issues it inline once poll says the tty is ready, where it=
 can
> > > > then sleep in io_uring_enter().
> > > >
> > > > Patches 1-2 are prep. The line discipline read and write ops get th=
e
> > > > kiocb rather than the file, and the read op becomes an iov_iter bas=
ed
> > > > one, which gets rid of the 64 byte bounce loop and the cookie
> > > > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hd=
lc
> > > > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > > > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() fro=
m
> > > > failing a nowait write with -EINTR because io_uring task work is
> > > > pending, and patch 6 adds a selftest for the io_uring case.
> > > >
> > > > One behavior change to note from patch 2: with VMIN above 64, a
> > > > non-canonical read no longer returns after the first 64 bytes.
> > >
> > > So the goal here is to use io_uring for tty connections?  While that =
is
> > > cool, who actually needs this?  Are people doing lots of tty connecti=
ons
> > > that they care about the overhead of a normal read/write?
> >
> > We run systems with configurations such as 3 uarts running at 12M baud.
> >
> > Would this help with that sort of use case?
>
> Are you seeing latencies or problems running at that rate today?  That
> doesn't seem very "high speed" compared to storage i/o rates these days.

I'm not sure about latency since our use case is not particularly latency
sensitive in general, however we have seen a lot of issues with RX buffer
overruns that are non-trivial to handle due to the relatively high RX rates=
.

We're trying to move to DMA driven RX but I haven't come up with a
reliable way to do that since the DMA engine on our SoC appears to
require dynamic descriptor resizing to handle more than 1 UART at
12M baud.

This is tricky since our sunxi h616's dmaengine can stall with DMA
descriptors above size 1 if say there's only 1 byte received over uart
before a response is expected. The issue is that the dmaengine's speed
limits are tied more with descriptor count than bytes being transferred
so we need to dynamically scale the descriptor size up when the FIFO's
have a substantial backlog. I've prototyped something along these lines
but have not managed to make it fully reliable.

Not to mention it's way too easy to run into interrupt storms as well so
a hybrid irq poll strategy also seems to be needed to deal with that.

I'm not sure if this is the best way of handling this but I've essentially
tried using FIFO threshold triggered interrupts to dynamically resize
dma descriptors, this kind of works but the logic is super complicated.

I did find a ton of UART bugs in the process of trying to make this work
reliably so I've been sending in patches fixing those initially.

>
> thanks,
>
> greg k-h
