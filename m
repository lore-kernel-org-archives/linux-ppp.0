Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796754699;
	b=GfItBrNVRPgF7ZWfWP4zhjpUBok/UH75FP2N9GYcSHGokfvBA9L3O1WodTLGyNgd2Hoq
	 7v6CXs+iRwovUyTqlGRnkXhf+U49YWtd0Qplxkip+r7m9VLgcRdhqFR+nFa9HFVXPzDr/
	 ZaaYTHCoLHySxSLkyRoCCo/DK/0muO8asHseyIqEyF2yf1oxrIzaih+YTTw85SPl6qn1b
	 fNV5GJiMehCb7byIOIEFei0GLza0R2BBbXiZlkEaIf5MZaVPzrl40WyPTfGPtlrQm0jx5
	 5ilZ6fKFDUlBt5NWCeT8eOk9hr7JlkDcL5Rnioidn6LY79w6Nd7jxP4Zw2JbbgPQEoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
	b=Lxkff4cpOvZuOA7NQ1ufjNKYhXIqd00PVuTskbnyi60uQ75CLqxw/nbWB69QP8Zjan+o
	 1GmwcD3h5am1TE8H1qx+ks696Z05l4g+PTTWe1rZmGE2MkpK2lADBJbw7Jz0c1HHuTXax
	 i5KRfmXGegiG1Luzr4csHCySy6eSsHOvRFZwQO20JEudPNorKA09eTcAfER9b1YdQGxkK
	 Kv8MB4a/rpd9pn7xgKX2RVoWJjxLaZG185UwONKUyRN00MiV6YxyxJrfS9c+s8PEa1SFt
	 8tLzj+yg2IFRmBEpRD5TbFFKS93+eZKxNlEQWTdISp7lOGBO80gcnyWMtx4aFyELTMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMhnRgW+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AF1606A32F
	for <linux-ppp@vger.kernel.org>; Tue,  8 Dec 2026 18:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09AF1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMhnRgW+
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-99075306daaso10427241.3
        for <linux-ppp@vger.kernel.org>; Tue, 08 Dec 2026 10:31:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796754698; cv=none;
        d=google.com; s=arc-20260327;
        b=cjld4IutZxyopnutzT+bpbbZAI+xQ8LbGXlhG2Fy9sEk+7EBhmOCBeHGaTDmP+AcHu
         8NPHcSVgVGwyvgOVBztKUB25QuXpsbZnKukqgz2af5xZ/33z+Cr9aLDjMA3q01BKKvE4
         9oSJFCuccV/8W6VPviEiby/DMsBtjc1m7WS0NIESumKauE0gj+S9PfxRIMUNR1WlKjf+
         KlEzKELIUxRNT+8CRSSdxIk3NMP6Y/RwGpOusL7qZfoUfnQyCUte09g9Dt5+xfuKq14F
         eKGG7dRDi2X8Yw/PcMGsSMm6idzkGFG6F4hcwqv9879pPzRNDykV6XHS4eUvd6aP94WK
         I3og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        fh=RWihFHwXWQp6gWBs2vgHnjBVAmdqN0pg/HfLhs4nwoY=;
        b=qMjTBE8Zv70g7GQwm6UP2/Pqa91uEHt63xRftNwUwOMSVWMf1supZamx1oPSlWzynI
         Mr179PUz2SUMSPj+MRgfi4mI7+DX0FxyfayVEC53QqjLzs2AytEP5M5S7bmakCO2JiOw
         5sDK3pGyyimcPJKqwHYVIL5D9dZRNtP3ibRDzEXS87d5bKN2flScP/uV2x8ilLpbqvpH
         o82epN41/Nlh9Ea1cAvViGE4yCRAYO9K1xG8eNnp0GvVDkA6UUyn3OMjWXR0tNFnD2nf
         ogkDD2E9w9w2Q/9SPs+DKEmbOxigokVtU3dzy0ElS+ImG6deXpDwiWBvOEXL78ePSIol
         H2sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796754698; x=1797359498; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        b=hMhnRgW+cVT3SOMgOTZp73cy+dNeRkFKHluxwA608euM6gfkM8GDYbDV4o9XDeQAyc
         lI76xclnaWJdbDN+9dwIbRffW6o/bVqJCJ1x+7220sTZX4Z3b8u27QNPK3yDuRToeEio
         NesAn8U14n/qpLygxszHJWEDgxaZbZectaCz5qpgpUHEf2ZR+Cwj+TSEboQAmskc1+xt
         l87J5fDmINgsKLP+QrCZOGWbrX+D2Qn+PSpr5FUkRMCtWBGN285LIA91IG0cAWbQhjE6
         ecUyyc8dZPHrFTiJ9uwrz1L3AzDGnH9v3hbuZ2lKaVboChEqWCOna5unPxUCf4mdEFjW
         cVMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754698; x=1797359498;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ql4TkU8+sxtPiFVvfaG0OcorSfaudSBa80VcTU4BdBQ=;
        b=oJoKedwP/9oCGms4mTYH0Fgf3uQ0ld54FlqieRYAs1reJi6Blh8DFVMO/7BOgaXbcJ
         HJDYJ7glg6+PCiNyfZdGadjfKUG+u4hvt9KNnp/akVqVglSXtKm8olHzEqnEmxz/NBHd
         y+aUUzhSYgi0JyjodMmwkY8f7HQTXVA8IwHv7Dmg66FpluiN2arQm1aPc8urMTxQ7SN4
         R7+0bOypPCgUhxY2pr/wFbmcy2N8bed6XyfYAVzudZpHH4u6rvapujtKCDBwxqO6D/6x
         O8ivgIqS1CQHSs8QKpYXHqxR0lCbr/19tQ0TMjJ0P5d7ViF0kcXpZvuovikgR+w+uQmM
         0/UQ==
X-Forwarded-Encrypted: i=1; AL+hErGmvo8JhLuZL4BCD6kvJe+UZC99QYLnWGbr79a9zGmQZQFueOaJzxtpbZ6FDoE44nqY+x4WTJCyFy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYHgTxe7f3v5E7gBW63Sobtuh2YwTjnSaX0MkencdOe6REJjV1
	rWZEtbCVkhsDTw54xMRuJqr77HsPRwjUR9v2bd8Lt2DaOVywioRUmQtrmhKJ0XnxVRdHV06GwTZ
	28E6CqMpeEErIBLGitYKzGKm/e4U+GPk=
X-Gm-Gg: AZFdTZdu3I7PG7W3ttefwbzTcrMD14lm35VtJ1NnNVQW0q4iksX4bnnriqVkZ2Ccxb9
	rsUKb75+ylCnXxl6s6MUTr3cNMyDnRmICPIqM7W6ZdHGgrgiA16EXVFeEiSNwPLQNrbq9grZVPC
	0RMIe62l4VT8jACcMmKHK8gpsshZCgVSY5MV+BQ/AhZVE9jgcYphJu0Y5DxovztuJftKIjwU8NE
	1KQqge6fwJpPdnt2apUi2NAzFf870QGJlIYbpK2GeUP/cl4X4PE4dmNyZ0gqYZbwztU50DslH8R
	aD22zBajrN1Se20zqoPJrZvUdOj1QbagJTfVTWjkxQUHaY2GGfEW4IpHhtLzl83EIdnazwHVq9K
	ycSuP89RFJjQ26OSA9bgKZ4ZzTye1R40j9FGKYgYIAJ0MR+PbnbE/Y4Qm8z48VV7OSLKV6iIKWV
	sG82c9/qMoIRF2K/DLXFKKxxvvfdMmQBfJKKhd926hWaRyFG01SFHCuuwkPAwv0LDvUEHIOwaet
	dF52TUby1Qt6u4Mz3M3Ddf46a8q7GI=
X-Received: by 2002:a05:6102:6cf:b0:7d8:7198:9ff with SMTP id
 ada2fe7eead31-7db48ac8f3cmr61428137.5.1796754697899; Tue, 08 Dec 2026
 10:31:37 -0800 (PST)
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
 <2026120809-stubble-disloyal-f8c7@gregkh> <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
In-Reply-To: <fa3f5de7-e13a-4b49-ad0f-c3fc0bdcd645@kernel.dk>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 8 Dec 2026 11:31:26 -0700
X-Gm-Features: Aa3M54pwP_ChFYes77yYFEyJHk8oNUU3pSOo_jtcQSuOnecEE-Cx7FAOnOjtRnQ
Message-ID: <CADvTj4o=rWqqEg4Kn8muLfXRkX4ECsNqRgRczunuG0NvhAUF6g@mail.gmail.com>
Subject: Re: [PATCH 0/6] tty: support IOCB_NOWAIT for reads and writes
To: Jens Axboe <axboe@kernel.dk>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Daan De Meyer <daan@amutable.com>, 
	Christian Brauner <brauner@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, 
	linux-bluetooth@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-ppp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-serial@vger.kernel.org, oe-linux-nfc@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:29=E2=80=AFAM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/7/26 11:12 PM, Greg Kroah-Hartman wrote:
> > On Mon, Dec 07, 2026 at 02:32:38PM -0700, Jens Axboe wrote:
> >> Hi,
> >>
> >> ttys have no way of being told that a single read or write shouldn't
> >> block. IOCB_NOWAIT is never looked at, and the files don't set
> >> FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
> >> io-wq or issues it inline once poll says the tty is ready, where it ca=
n
> >> then sleep in io_uring_enter().
> >>
> >> Patches 1-2 are prep. The line discipline read and write ops get the
> >> kiocb rather than the file, and the read op becomes an iov_iter based
> >> one, which gets rid of the 64 byte bounce loop and the cookie
> >> continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
> >> and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
> >> FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
> >> failing a nowait write with -EINTR because io_uring task work is
> >> pending, and patch 6 adds a selftest for the io_uring case.
> >>
> >> One behavior change to note from patch 2: with VMIN above 64, a
> >> non-canonical read no longer returns after the first 64 bytes.
> >
> > So the goal here is to use io_uring for tty connections?  While that is
> > cool, who actually needs this?  Are people doing lots of tty connection=
s
> > that they care about the overhead of a normal read/write?
> >
> > Ok, as I write this, I guess cell modems would care as that's how cpus
> > are tied to them for network data, but even then, the overall speeds
> > seem quite low to require io_uring.
>
> The goal is not specifically to use io_uring for tty connections, it's
> to ensure that the kernel drivers are sane and predictable and allow the
> use of proper nonblocking IO for any device type, really. We have a long
> history of shitty and unreliable nonblock semantics, and let's not get
> into the historical mistake that is O_NONBLOCK!
>
> And while tty and model speeds are obviously low, there's no need to
> equate io_uring usage with only being for the fastest and lowest of
> lateancies. While it does do that, it's also just a generic async
> interface that you should be able to use across any file type,
> predictably.

One rather common issue I've run into is that uart TX doesn't have
a good way to provide frame separation, we can kind of hack around
this issue in userspace but it's not ideal so I had prototyped using
io_uring to allow submission of multiple opaque frames:
https://lore.kernel.org/all/20261208-submit-serial-framed-tx-v1-v1-0-07c775=
4dbdee@gmail.com/T/

>
> I sent out 11 short series for this, with the hopes of closing all of
> these gaps once and for all.
>
> > Anyway, sashiko turned up a few issues, if you want to address them?
>
> For sure, I'll take a look at them.
>
> --
> Jens Axboe
>
