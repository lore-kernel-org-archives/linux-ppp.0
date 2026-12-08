Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711448;
	b=YZkHQkmPWx4/3CTir1WsI39JUqHWRiAaqDTEiMO3x/1EUuaujxo6v0CQgS2BL1tY/5bC
	 aBBvxXbNakKIzfTgUdZFoorDzGBUjyFeCsCt9BRmdJ0qmeeQkJaOs3BApHuY3/hHCxh0K
	 zSl6t8PS7rNCdw+UKbQrjWBsvbrEKQnVNohejHkmm8LrwL6DnFXJaaXzFxsIbk5LrWqur
	 9S3Us6LwUUNgNFjog6WaluFg6ISSYmG1SVYslDFgShq5+c+t9X/bS3qjC3cSONsfuKYu3
	 6BIWqyCz5U7PMWpwvZ3Bg2hWGp3/Jdzy8jlluOtp+DB+1ytDu8j5/VYlmqk0++XwyrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
	b=ZB5uW8/c3bHt/uTmmp0MpSuGsjFb69LwY6JGuOGtHyxcqDYsIodnfCMnoT0M9SA6BKGs
	 OXq7Gs8U61WK9qq+vDbBMD06royu+qoZtka0HM/Dne45HLHXknUgA7OfTz7+pdt08g3P1
	 sYEO9Mi/LNaEIsWrq3jsex23nANB8BR/wxVmtgA46BYei9AuPzAvflovtyKzsOCKV4PYl
	 0hX0n6E1NLNXOUKgRbDxH20U0N3cf6h2UZaSInGj1tb909DsRngrskL/tlxazchSMQlny
	 GbxDidgjjGq7WnWmd5zET/xVlHEW+LRj4icwuiZUpZirB133eerRalbeA8fr3FSFRCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuFABrtt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DE4606A334
	for <linux-ppp@vger.kernel.org>; Tue,  8 Dec 2026 06:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82DE4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuFABrtt
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f02470d653so987959e0c.3
        for <linux-ppp@vger.kernel.org>; Mon, 07 Dec 2026 22:30:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796711447; cv=none;
        d=google.com; s=arc-20260327;
        b=rh6CFAwcGX8UDDUtH/Txd71tkjfZLhzLtLUSNNkFXOARSJ4c+LYMTNE1KYyqjyRKb9
         r7Cf/KrH3vKkK8g8BE+2Bb+6jRnhXsWxqhn0O8CG2TlXdqF9Cnzo4eW6jLTqkRzVGzrS
         xIrYM11sz+Wrsh4rd01bVs6krD6/A5ss1NnkpdhUj78PCrkc8mPznXdLqu8nCNIKftNg
         O0LW6Rl7R/3oNkMVs7Ng/L6f0H6JgV0vErD/hfQ7MEJtwbtVy8OOTyoJ/pEG8kp1P9HH
         eNaJvsKMGOLK1DRVda0l2YIT1iJwVl7o107pWv2ySG6r7MXBREVXiUKAVpKigt7Jha6q
         aN4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        fh=WN1IwkDm9Uot+v1KfkFBE5VmBoULVmg6lf8mX5eLrbA=;
        b=ha0EfUOOh8EBeHWVJOn88f3VSl+bdXpIuQXoKBH83RKs5lEqc/hNGRDnWssL/6h5+T
         Vv+EsRQgAZthRonkJDFBcP6fNXFfDt7q5DVNFHvYy7rcEPMR/8Babb24+8oBmSXL3iYd
         sDPDsGqhyzJ3leIbHG7xQ26FpPGiAbFHf9yeMRMNMSDLv3oMkOfUHMrcLfxYeR39eygj
         ayV9qfBFyY2NSx1lMP6TTqvA5cK5eRT6m3ddVnTcgqSMEdlI74y6bvmeNQQFT72dtP8g
         0cHxKOF+wMy452uj+LBA6V6oRtQO19igBSoEJgesL6QAABYrpJEJKCVwOGKkjeE4Ypsg
         wtzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711447; x=1797316247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        b=QuFABrttpbDnmCN0+weQ5KKalgC+jX9n/qT3NZcyRI1fjTtd3uDzEOXSI+zv+6eRlt
         MErv9KczJlCs9PIdmJXb2+aDAsh8XTXA937ncsdnxrZFtxC2FkgQsxbgvFebOBSLTGpv
         aBJS5qBHetiPd4O7YOoa4j4hceg08Ua4Af9XHV/8+M5Mtzzi/BimskiHikUiRfhR1JpO
         U3J1FXIhR2GQBbrI7yHkdXVi2N1Aw0HXiAa/7N4982JO4tboS7MV/Znb4VDAPRetOoks
         W8H4rDB+t0qlmMiZtPa6siT0onRboxqbmgqSi53pGYC7asRPT7SeB9EbFr793VtW58KU
         hukg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711447; x=1797316247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyrQYLZG06gt5BaxtykcAYbRm9gr66+4p7YzUnz2LN8=;
        b=w3sSJkmU3qrk2q45X225QyuH2y2kKOBmRhNx3zsudppu0N0TOTq8zJbaREpW5VNA1V
         i11yti1YZ13CxN+GjvXw3c5mNlfKwRs7Jmayw14DiXPnaj+huyM9gDujpyuutbrKZrUs
         3jVXT3z2yCVr+gcWiFQ+yFOU1tUC/2s4eNUiqURxtNK1CcP5YCYEXhytsNvW0ISaROi9
         baVWuuGLGCIuYJ2VNVDkZVpsUfM/ljSg3ZQSnmM3Ke42APObtWPjGiB3Rk5j/ikMvCL+
         53VFGhtrwcoOg+yyB4PcyKbUw++57ZiR9yOrTiWjWcrhCzGoCGoUhL/Byi6fHco0zjcx
         lIlg==
X-Forwarded-Encrypted: i=1; AL+hErFZnH3DInsHiv9ep1Lio+c3hWxutZwsh89UJgzSw+HiuM1us/rdBhZNSsuKeVTiw5kSQPkVI9Gp4/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuR6ENQLfGiordA79cpEz/xukp+8bUwHwu6acc14sRKk/qrX07
	XsamvNIm/c5ysrKLwlp6Q31e2Z9fZN3GqBrfs2DjeJALLEF6lNxS++oAMrIrnf8XiLe58kme4Qj
	PuSB6h5lAw+Y/opVHIsjNdZhEAptCHvE=
X-Gm-Gg: AZFdTZdByMgHnxihc5ijolT9mHmtsfSCsI9GSU70HsdpBN/jpD0x7BKJVRRjZtkHwvA
	fcmOq8bC4/mYkOm5GqZEm0v+kALIgQFW4zyNBLYqyBlEhjcvaATXnVG/WFE8+twewYWOBItmMhG
	aHE6Fhue4Y+yUX3S6+Ow+lnpvlO9kPUE4zXubsPKp9Y3EqXH/gQWuW2+4uRWZ1Ot9GpftRLYP1H
	KyDoYgBuDJ5ysGNKrmY10Xa3bdGkM0hcbRSiqQHlB9xAuU31Cv/dp8rnktfnVTCv8mVJRujMDRU
	b74sVUQsPzaJfsPLFROM6q6e7PneE9RSwNtUlNxrJ82Mt1t+1rc0CTpx1inqoi7XOMOcqespsf/
	VwQ3TWqh0Tcjhzwd5kprru0g4LUuVGdxGLx64Yn6MpRKabuH2+NKNqSllzjEtcgQMdac1F2KW89
	qjxjVXxQD6NejURhpWOhK1VilSE5I1XR0JJnu2MDC4K84Uh7pQ0DC3K2qF3QbDEPmLKSOWJKRfK
	ZAS0M/9+92KA4c5/mG0zQ0Gfsp+VYQ=
X-Received: by 2002:a05:6122:c9c:b0:5f0:452a:7a1d with SMTP id
 71dfb90a1353d-5f0452a7ebbmr2426918e0c.14.1796711446432; Mon, 07 Dec 2026
 22:30:46 -0800 (PST)
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk> <2026120809-stubble-disloyal-f8c7@gregkh>
In-Reply-To: <2026120809-stubble-disloyal-f8c7@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 7 Dec 2026 23:30:35 -0700
X-Gm-Features: Aa3M54ogFNg04RELarvMFds4n8o15eY4qxNSdKRLr5VmeH1q-mSoboPSuLYzlTg
Message-ID: <CADvTj4odCeG-yxyxJahkLQ6wR0BjjE8RaZF8We1XuwHTRopOUw@mail.gmail.com>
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

On Mon, Dec 7, 2026 at 11:13=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> > Hi,
> >
> > ttys have no way of being told that a single read or write shouldn't
> > block. IOCB_NOWAIT is never looked at, and the files don't set
> > FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> > io-wq or issues it inline once poll says the tty is ready, where it can
> > then sleep in io_uring_enter().
> >
> > Patches 1-2 are prep. The line discipline read and write ops get the
> > kiocb rather than the file, and the read op becomes an iov_iter based
> > one, which gets rid of the 64 byte bounce loop and the cookie
> > continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> > and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> > FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> > failing a nowait write with -EINTR because io_uring task work is
> > pending, and patch 6 adds a selftest for the io_uring case.
> >
> > One behavior change to note from patch 2: with VMIN above 64, a
> > non-canonical read no longer returns after the first 64 bytes.
>
> So the goal here is to use io_uring for tty connections?  While that is
> cool, who actually needs this?  Are people doing lots of tty connections
> that they care about the overhead of a normal read/write?

We run systems with configurations such as 3 uarts running at 12M baud.

Would this help with that sort of use case?

> Ok, as I write this, I guess cell modems would care as that's how cpus
> are tied to them for network data, but even then, the overall speeds
> seem quite low to require io_uring.
>
> Anyway, sashiko turned up a few issues, if you want to address them?
>
> thanks,
>
> greg k-h
>
