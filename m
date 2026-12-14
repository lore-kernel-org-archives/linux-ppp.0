Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292588;
	b=esJZBW0fdk78oVPJnFzjN9f/CmBuibie2PqavK+tUANdmRKkvHf2A8yN+EhBnrZphXK7
	 khZYLQhTbzBruvqyDWgp9hTmAd8MekbyFNGAGBMzVPYDNGKeLn+0wNwp0gajLtnbEIn5P
	 BaDfgZk5QKKuJvElHNIZujzUlqCY6KYtiJaanOK+vywEoM4xJH4ocXsnN5JsJoY+mLfoi
	 zoiJ5M6iyXXThAYjTYrkCg8vhBApZE5SjeMKoM4dTQOYhSLjSfBHjt744efrz7F3U02bg
	 70RsZ8NyEQzbXforrhvshbC0tNUa9A1GhI2+XBjocZ9EJ4VPqOw8271MwPTMHiuV/Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=votmjT/yWMjwsL+aJigGcohHH0Lqw0O47u1oaXioJJg=;
	b=5bGnNJA1GxbXGuBEkBtKieqFbOiFxiBPexo66ttMXTVRGf+gbvafYRbXt2TJX6gX4vIJ
	 o9ImDc60mSRkZLVrCkx1vgExymaVJJbNvG05eI2cAjzYNhHcH39/bQg72REb4DR+Woizk
	 MtO0ameM7XpXBIhpRNfGqyX/PJ9u5M6M5E8RmKmKI0AW7u1FM4dhIAUcS3PSNao/acxUJ
	 q8X3SC94SzJTl/F9jpAlSvcElymcwolSwTGXnocoT05NZB8mYA1s77FUHH9gwATLRY/fV
	 8wEZID3xfo+mK9Kb9F+aNr0dontKT3RazgTcZ4jgwQazQno5tRwqOMDEgy7gWhgV++w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yoHbNszF;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86889606A31F
	for <linux-ppp@vger.kernel.org>; Mon, 14 Dec 2026 23:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86889606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yoHbNszF
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f03920c477so1436705ad.2
        for <linux-ppp@vger.kernel.org>; Mon, 14 Dec 2026 15:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292587; x=1797897387; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=votmjT/yWMjwsL+aJigGcohHH0Lqw0O47u1oaXioJJg=;
        b=yoHbNszFHYJRstJZlfsA4JuI7aEc+dqFbm/YLfz7D++3RAUcdNXs6GMPQF1a1F9ZHP
         0fdxt1dWeAifOGk6WKFjnduziLs/PmYZ8hwyugm4zEM+RRu0qWWySu5jAqvt8yr4Gp3I
         AuHubM/K8cMfH6096NSwFgiV9L60SjczijMXinleOaoOGuH+KtW5idklvBmgoLn7CxPa
         TEJcc0r0m/GreVjpKah5ZMMJmE8wcKeOVY71XEo0zmF4ovWeSXRs5MtIXI4R8Q+hKbau
         YsJlKTbNkJVmNJ17fsfBw6cxWBP3zIkGq3UNPIES8zrSRXcueH9+nXgZCdy5KMA6NkN/
         QLaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292587; x=1797897387;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=votmjT/yWMjwsL+aJigGcohHH0Lqw0O47u1oaXioJJg=;
        b=Hx75uEKu95tiuA5avdHDOJGnDEKjpbcVW4kXINfkq7oTnmbo1+vYkiMVoUU8kB35Iy
         qo5VA0VhLjZ1HHWYPmNAn8gwO72xNEQPcMny9N5wDm+Uvdwo7Qnc8WOJM1uz0MkTZCeH
         ABtL731NP+jorfpoPWRuKbZWcpcyp6wJlbPaio/XvQbvEd2JHJ/n3Y5ZtxMpbcuCO74I
         FFc/AYRXnZE8PgUmm6MrZPTLIxvnpj2oAXFWUE1xTqJaJZl9a3GOda5Wek5qwoF/MqDs
         xoQ6otTBAL+Xv57764x8Q5mCllOQDlkhgaDg/VLjccmzP0F2Angh5u56yxeDptSFF8Ep
         S8+Q==
X-Forwarded-Encrypted: i=1; AL+hErHSRPzi0GXFClUoSu+RIM+TJ8U1Mx4fRaZnL3j90ejkuckvPWBRijrgX1Y8gqjA8yKoqrOVA/Z0+tk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXFllaPOqAXaX/IX017ayT1/CsvpxkR3O0iyi0DKSA1uK7izRC
	juL0YdXOXUyy3RqP9Ua8gixtNJ6LGPLJZ0wAzSLs8bc3Djr4P2R1ZGcyKdOHw4p7hJk=
X-Gm-Gg: AZFdTZeU9kjFfkryxqH05h9eBlIhuYl21oev/GPtVshYXk642MFgYcjHsy8QojTWdWW
	eIfT/Gz/fxZHLo/RpznqH4VHztducasK5gWJ2kED731rst83/V2M5+8mOarV/zrthdVa4com/ym
	JcsfnVFFbt6gEoogaEfot78lEsm4M410ngliL24LdDTdwPOAU9O0MxjXlgYOY6/UcTyTlDoWX5f
	/urYsqg3vaOT0L6NfFgFq27HsTHgBw+vEBvDvS1m7G6iVT+lE5DgggolAMJdps/fDDZfC0pIpBW
	QC6Y+RwzS07xNpDGUf06Wt8ONAWwX30dJv97+scZMMOStpsiUI9a58lX36fK2yKNFGA7gWDahwN
	sHeIjyz4Ze7MaOcbsIX4hBOBkf5qY7JbpFcyx5SIwtIpQevQOyqBMh2wf05208Xxw+vIfwwFF3H
	3BCLO2a43O5rELYTardMp+3P7QfDa4nsJfR4wODSTGvbVIzI8SFQmT8c4303A+lakphKX98AXYS
	wNeijQtt17sl7pKqkp+M/7heL/lixquak7/iU10sjQg1wrDlBv9d1ZFBJYj0ZejfdtRcYetf3Xt
	CGutmrzbs87QkhQ/wuZJmT8pB7jF+mpTNUWCohyPmoIYYUk2lFffg0Cxnb7EDB1B0mML01g3okG
	+y2cLrBs8QUUnsi6/4OTNuO/o3G2syiFtiMYn+O9E86xKwH6B
X-Received: by 2002:a17:903:4b28:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f4a92d8b75mr63499265ad.46.1797292586813;
        Mon, 14 Dec 2026 15:56:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc9d12sm380935ad.63.2026.12.14.15.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:56:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH v3 0/6] tty: support IOCB_NOWAIT for reads and writes
Date: Mon, 14 Dec 2026 16:56:24 -0700
Message-Id: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ7CIBQFr2JYiwFKIHXlPYwLoB+LNdQAok3Tu
 wt1UxOXk7yZN6MIwUFEx92MAmQX3egLNPsdMr3yV8CuK4wYYYIyIrEfX8olnNKEtTVCakGlMgQ
 V4RHAuvcaO1++HJ/6BibVQl30LqYxTOtbpnX3N5wpJhiMtoJyylvbngYIHu6HbkA1nNlWbX9UV
 lSpmo5xw1XRt+qyLB/1DYc28QAAAA==
X-Change-ID: 20261207-nowait-tty-bfc67b617ac0
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 Daan De Meyer <daan@amutable.com>, Christian Brauner <brauner@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 David Heidelberg <david@ixit.cz>, Simon Horman <horms@kernel.org>, 
 Willem de Bruijn <willemb@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-bluetooth@vger.kernel.org, 
 linux-input@vger.kernel.org, linux-ppp@vger.kernel.org, 
 netdev@vger.kernel.org, linux-serial@vger.kernel.org, 
 oe-linux-nfc@lists.linux.dev, linux-kselftest@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

ttys have no way of being told that a single read or write shouldn't
block. IOCB_NOWAIT is never looked at, and the files don't set
FMODE_NOWAIT, so RWF_NOWAIT fails and io_uring either punts tty IO to
io-wq or issues it inline once poll says the tty is ready, where it can
then sleep in io_uring_enter().

Patches 1-2 are prep. The line discipline read and write ops get the
kiocb rather than the file, and the read op becomes an iov_iter based
one, which gets rid of the 64 byte bounce loop and the cookie
continuation in tty_read(). Patch 3 makes the tty core, n_tty, n_hdlc
and serport treat IOCB_NOWAIT like O_NONBLOCK, and patch 4 sets
FMODE_NOWAIT on tty and ptmx files. Patch 5 stops n_tty_write() from
failing a nowait write with -EINTR because io_uring task work is
pending, and patch 6 adds a selftest for the io_uring case.

One behavior change to note from patch 2: with VMIN above 64, a
non-canonical read no longer returns after the first 64 bytes.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Changes in v3:
- n_tty: track if the read took data out of the read buffer, rather
  than compare read_tail to where it started. A flush can reset it
  while termios_rwsem is dropped (Sashiko)
- n_tty: don't call n_tty_check_unthrottle() twice when a read is
  done (Sashiko)
- n_tty: only be on the wait queue while waiting for input, not for
  the copies to userspace (Sashiko)
- n_tty: IOCB_NOWAIT on a file that isn't O_NONBLOCK doesn't return
  less than VMIN with VTIME set either, it can't wait for the timer
  (Sashiko)
- n_tty: use wq_has_sleeper() for the wakeup when atomic_read_lock is
  dropped, and issue it for a packet mode status change or a closed
  other end as well (Sashiko)
- Issue a wakeup when a line discipline change is done, nonblocking
  I/O gets -EAGAIN while it's pending (Sashiko)
- Don't set FMODE_NOWAIT for the VT console, its write takes the
  console lock (Sashiko)
- selftest: the read with VMIN and VTIME must return all of VMIN
- Link to v2: https://patch.msgid.link/20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk

Changes in v2:
- n_tty: call n_tty_check_unthrottle() when the read is done, the loop
  doesn't get there if the read filled up (Sashiko)
- n_tty: return what was read if the input is flushed while
  termios_rwsem is dropped for a copy, rather than wait (Sashiko)
- n_tty: don't skip the pending input flush for IOCB_NOWAIT. poll does
  it anyway, and skipping it could return 0 with VMIN and VTIME both 0
  or lose the last pty output on close (Sashiko)
- n_tty: IOCB_NOWAIT on a file that isn't O_NONBLOCK doesn't return
  less than VMIN when VTIME is 0 (Sashiko)
- n_tty: wake waiters if input is left when atomic_read_lock is
  dropped (Sashiko)
- Reword the FMODE_NOWAIT commit message (Sashiko)
- selftest: add read_with_vmin, don't rely on a sleep in
  write_without_room, skip on -EACCES, use KHDR_INCLUDES (Sashiko)
- Link to v1: https://patch.msgid.link/20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk

---
Daan De Meyer (2):
      tty: n_tty: don't fail IOCB_NOWAIT writes on signals
      selftests/tty: test that io_uring doesn't sleep on a pty

Jens Axboe (4):
      tty: pass the kiocb to the line discipline read and write ops
      tty: turn the line discipline read op into a read_iter
      tty: honor IOCB_NOWAIT like O_NONBLOCK on read and write
      tty: set FMODE_NOWAIT on tty files

 drivers/bluetooth/hci_ldisc.c                   |   7 +-
 drivers/input/serio/serport.c                   |  10 +-
 drivers/net/ppp/ppp_async.c                     |   6 +-
 drivers/net/ppp/ppp_synctty.c                   |   5 +-
 drivers/tty/n_gsm.c                             |  15 +-
 drivers/tty/n_hdlc.c                            |  60 ++---
 drivers/tty/n_null.c                            |   6 +-
 drivers/tty/n_tty.c                             | 258 ++++++++++++++-------
 drivers/tty/pty.c                               |   1 +
 drivers/tty/tty_io.c                            | 112 +++------
 drivers/tty/tty_ldisc.c                         |   3 +
 drivers/tty/vt/vt.c                             |   3 +
 include/linux/tty.h                             |   8 +-
 include/linux/tty_ldisc.h                       |  16 +-
 net/nfc/nci/uart.c                              |   7 +-
 tools/testing/selftests/tty/.gitignore          |   1 +
 tools/testing/selftests/tty/Makefile            |   4 +-
 tools/testing/selftests/tty/config              |   1 +
 tools/testing/selftests/tty/tty_io_uring_test.c | 296 ++++++++++++++++++++++++
 19 files changed, 569 insertions(+), 250 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-tty-bfc67b617ac0

Best regards,
--  
Jens Axboe

