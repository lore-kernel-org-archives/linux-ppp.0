Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679164;
	b=Uzoa07plEdHRaB8gy86Qts0srmrpn+4NhXrp1SWQnmBFranllBs/9FMJ9/3BfmVu9SCo
	 ehRzzhOTVmHYGy+Vgf6YPv1e75CAuhHFn2nU3E+uNGiS5WkM+rs0llOQoTLsTZFa+r6bQ
	 fIldGI0IXZzv6Ci11ZQ32mucZB4PX7KSL7Yo2uk9OrsLOxbarnagINdGtHTUIraWfMamj
	 T+9m3riAyUtXtXSXO9LinXiof6jXS+MRKcwuVZLCBzP5UK1TJHuBO1Aec8zbUrQK29mqi
	 OQ52zUQ9ECDx7e10k5hFI4rC+gqtc8VU+dgAB5J7hdNZOuCNrxkjJVrcn72RoSA9lfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7qU5viVbmt9o3nORn28dzM4uzxlnNLxXeSyyp6C81ZI=;
	b=FJc+jvBLlkUBInqPdQCCU6u2cvCXOxpnaz8AQFb05T9tt4RkRTgtj5KX0uwvMOnTjJx8
	 zdhUEqAWnaTyAaqU599Uoi+PtI2d4Ekn2Q+jOFYFcFr2RyPInTMqZx/eLWp1OOC31lg7p
	 MYvYYDfZ70BQvWSGsEK/dVBa6s1CIYpA4fUDvZ/ZNLVzfB82bLvrGLzRuJYj2EPLMW/xC
	 CZknoMzXPuyjLoyiwX0Vw6ASfzVEc1n9vdbsUr+SR/U3Lfc47bXH9biuTAwv4TRPuNLDW
	 uGpi6qoaWTSbACZw2kUF9Ub3vtagNYYsszWzK6YZZz4gOu9vw89ppoYNSwmCssp9qhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eFzidGP0;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED97606A33F
	for <linux-ppp@vger.kernel.org>; Mon,  7 Dec 2026 21:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED97606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eFzidGP0
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8431429eec.0
        for <linux-ppp@vger.kernel.org>; Mon, 07 Dec 2026 13:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679163; x=1797283963; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7qU5viVbmt9o3nORn28dzM4uzxlnNLxXeSyyp6C81ZI=;
        b=eFzidGP0+P6uZIn78IoXc3st2lShqCqVWEuxVEUoBDgCa745ndSneaJ+CN7//gDhqT
         BMkIQVbvDRoVSq9sN/Lh24pPImgAucyVufMESQd7YEe8NTMHmaW3dsKgIB+l/4GgiaIT
         Gg6LXlLlNdOBK8HPJCXD1OVU8cx9dWNOdpZupwp/HBuekyV2bsqjvLNgQo6Eg12QwSKC
         brpA0iZFeuMVmadW4g1UKHmjUwgBhYWL10U37FdnyN2ZhkwiFXUC0oqeIhaZkNzjc48e
         UsikXHM9lnvdGg5uGh8d7RTFyzvatLm292NQd4O6wuTs5UuEgnN+QVlMxH19wUyxFWz9
         a8og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679163; x=1797283963;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7qU5viVbmt9o3nORn28dzM4uzxlnNLxXeSyyp6C81ZI=;
        b=ZuDhbx5AfIg8SjAT0IFC3ui+MwBc090nRNW0d4zsoa67QLRPlHnCdA6qsKhIHOfAXo
         Wb1GPQBz/mJcC10vSNmzdUulMp29gdzNcyyUzl7yQpXYohoc+fZ+h/S1XEgSdOeThDLh
         MUUzwMDOrZZ2YDBxv7azm3ITdeAZ81vmHyVgwPPj42mlpip3mY13YoLiB7Q7wnvJGSUt
         JCqcvavpEVxCuT3tJ2LSWDcCgEtXsK4vbShaxLXFVjG+xmbbQhLvPNyBEbrc8VnLHUC9
         c7AFgIuIzqJaK0QPGm+Pkuodgg+6G19Jqtj8VtFrI5g2GEcs7IRv/UVe1FL47kqkqAbs
         bgGQ==
X-Forwarded-Encrypted: i=1; AL+hErGrGhoilSjSwTsa7iK82eyb4z9RqrcEV6yZXMExzz5mv5n6qGoYE4au8dkqGxT5mO0xJX5+n3J68Ek=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcut2JOSHQS+LHJl0Zk/Ts2P1k6SIQ2pNz13lqAJGP8uKqEEBG
	Of6+OysgByCbLazFILfvHWJJuXY5MzKth4mFIEHpOZ1NhHzaUE44jg5llrZrwDJtjWo=
X-Gm-Gg: AZFdTZdAduo4knboxukJXV2znt5cY9xnNDh7a2+wFQA9M50nOAgF/lO++d1acN4ux/x
	zGme2GSJT7JIKFVxFk3HRvLLHvbGYKT2cfTU9HYQ/ebCI96VnuC9q5OPuQq20ViIBdbxc1mhXR6
	79hnqTJZqOn/ZNDLkFDfU97++QhlOndAH3QWLUgrvryEithcS5eOLQroBdStJU9Rxr8IpzgvRiG
	T2VGZh+mmnJW0E3MYJ29wzRFByqnYrpDVtuh7ONz7V0uokIhIEFHADOEZA7mYGhJ3wYsfUAxxhk
	/G/Q85/hgO+AVDBgnUPTsqDFbvh8DIY+nr2eSE6RUv1xENOHYHHIXzd4ayVFDxYkyTut88V3mKe
	3eigyyl62nPdrJ++3q+8R8FdZ2rPvH9DnsCvkZFLqYRc7XKoiZdpE0umCVWgetji9CoXARfv5mD
	2mGJcDVNn/QAd80jUDAIjYCsfBJj/igV0Uyepk3AV6DPXf71V8wkVwfa0FP9aXhc4SKpEGcVT8M
	prqAjH3UEOkdMvZ9nUCN/ZZYdkxullUykjxrAUVIAWwV7WZ/grc7YYngbryCsa8i8PSio1GiGWL
	+yQTBlFKDINf2QBEWfJkI/np2A/OKIL2VkuyLgr5k4EuTfIF12WFZFePBf+DlwtHZUyA+emy7Xy
	NfQAU3q/D0sLY+j0aQouIRQs7FylmmIJ2thTNbnlrL8XtvKHC
X-Received: by 2002:a05:7300:d107:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-387520d28a0mr11411192eec.12.1796679162445;
        Mon, 07 Dec 2026 13:32:42 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm46056721eec.5.2026.12.07.13.32.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:32:41 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Date: Mon, 07 Dec 2026 14:32:39 -0700
Subject: [PATCH 1/6] tty: pass the kiocb to the line discipline read and
 write ops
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
Message-Id: <20261207-nowait-tty-v1-1-ecbf614149f9@kernel.dk>
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
In-Reply-To: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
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
 oe-linux-nfc@lists.linux.dev
X-Mailer: b4 0.15.2

The line discipline read and write ops get the file so they can check
O_NONBLOCK and whether the tty was hung up. Pass the kiocb instead,
which has the file and also carries the per-call IOCB_NOWAIT, so that
a later patch can honor that too. No functional changes.

redirected_tty_write() used to pass the redirect target file next to
the original kiocb, give it a kiocb of its own instead.

Cc: Marcel Holtmann <marcel@holtmann.org>
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: David Heidelberg <david@ixit.cz>
Cc: Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>
Cc: linux-bluetooth@vger.kernel.org
Cc: linux-input@vger.kernel.org
Cc: linux-ppp@vger.kernel.org
Cc: netdev@vger.kernel.org
Cc: linux-serial@vger.kernel.org
Cc: oe-linux-nfc@lists.linux.dev
Cc: Daan De Meyer <daan@amutable.com>
Cc: Christian Brauner <brauner@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/bluetooth/hci_ldisc.c |  4 ++--
 drivers/input/serio/serport.c |  2 +-
 drivers/net/ppp/ppp_async.c   |  4 ++--
 drivers/net/ppp/ppp_synctty.c |  4 ++--
 drivers/tty/n_gsm.c           |  8 ++++----
 drivers/tty/n_hdlc.c          | 12 ++++++------
 drivers/tty/n_null.c          |  4 ++--
 drivers/tty/n_tty.c           | 29 ++++++++++++++++-------------
 drivers/tty/tty_io.c          | 25 ++++++++++++++-----------
 include/linux/tty.h           |  4 ++--
 include/linux/tty_ldisc.h     | 10 +++++-----
 net/nfc/nci/uart.c            |  4 ++--
 12 files changed, 58 insertions(+), 52 deletions(-)

diff --git a/drivers/bluetooth/hci_ldisc.c b/drivers/bluetooth/hci_ldisc.c
index 697e32122cc8..f16650313b4a 100644
--- a/drivers/bluetooth/hci_ldisc.c
+++ b/drivers/bluetooth/hci_ldisc.c
@@ -859,14 +859,14 @@ static int hci_uart_tty_ioctl(struct tty_struct *tty, unsigned int cmd,
 /*
  * We don't provide read/write/poll interface for user space.
  */
-static ssize_t hci_uart_tty_read(struct tty_struct *tty, struct file *file,
+static ssize_t hci_uart_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 				 u8 *buf, size_t nr, void **cookie,
 				 unsigned long offset)
 {
 	return 0;
 }
 
-static ssize_t hci_uart_tty_write(struct tty_struct *tty, struct file *file,
+static ssize_t hci_uart_tty_write(struct tty_struct *tty, struct kiocb *iocb,
 				  const u8 *data, size_t count)
 {
 	return 0;
diff --git a/drivers/input/serio/serport.c b/drivers/input/serio/serport.c
index cabe3876c168..9ed445dec1e0 100644
--- a/drivers/input/serio/serport.c
+++ b/drivers/input/serio/serport.c
@@ -149,7 +149,7 @@ static void serport_ldisc_receive(struct tty_struct *tty, const u8 *cp,
  * returning 0 characters.
  */
 
-static ssize_t serport_ldisc_read(struct tty_struct * tty, struct file * file,
+static ssize_t serport_ldisc_read(struct tty_struct *tty, struct kiocb *iocb,
 				  u8 *kbuf, size_t nr, void **cookie,
 				  unsigned long offset)
 {
diff --git a/drivers/net/ppp/ppp_async.c b/drivers/net/ppp/ppp_async.c
index 6e6e2b944128..45a0aaeb3404 100644
--- a/drivers/net/ppp/ppp_async.c
+++ b/drivers/net/ppp/ppp_async.c
@@ -192,7 +192,7 @@ ppp_asynctty_close(struct tty_struct *tty)
  * Pppd reads and writes packets via /dev/ppp instead.
  */
 static ssize_t
-ppp_asynctty_read(struct tty_struct *tty, struct file *file, u8 *buf,
+ppp_asynctty_read(struct tty_struct *tty, struct kiocb *iocb, u8 *buf,
 		  size_t count, void **cookie, unsigned long offset)
 {
 	return -EAGAIN;
@@ -203,7 +203,7 @@ ppp_asynctty_read(struct tty_struct *tty, struct file *file, u8 *buf,
  * from the ppp generic stuff.
  */
 static ssize_t
-ppp_asynctty_write(struct tty_struct *tty, struct file *file, const u8 *buf,
+ppp_asynctty_write(struct tty_struct *tty, struct kiocb *iocb, const u8 *buf,
 		   size_t count)
 {
 	return -EAGAIN;
diff --git a/drivers/net/ppp/ppp_synctty.c b/drivers/net/ppp/ppp_synctty.c
index b90ae0583c84..42088aae85cd 100644
--- a/drivers/net/ppp/ppp_synctty.c
+++ b/drivers/net/ppp/ppp_synctty.c
@@ -188,7 +188,7 @@ ppp_sync_close(struct tty_struct *tty)
  * Pppd reads and writes packets via /dev/ppp instead.
  */
 static ssize_t
-ppp_sync_read(struct tty_struct *tty, struct file *file, u8 *buf, size_t count,
+ppp_sync_read(struct tty_struct *tty, struct kiocb *iocb, u8 *buf, size_t count,
 	      void **cookie, unsigned long offset)
 {
 	return -EAGAIN;
@@ -199,7 +199,7 @@ ppp_sync_read(struct tty_struct *tty, struct file *file, u8 *buf, size_t count,
  * from the ppp generic stuff.
  */
 static ssize_t
-ppp_sync_write(struct tty_struct *tty, struct file *file, const u8 *buf,
+ppp_sync_write(struct tty_struct *tty, struct kiocb *iocb, const u8 *buf,
 	       size_t count)
 {
 	return -EAGAIN;
diff --git a/drivers/tty/n_gsm.c b/drivers/tty/n_gsm.c
index e55779ff0af2..45d10857c3d1 100644
--- a/drivers/tty/n_gsm.c
+++ b/drivers/tty/n_gsm.c
@@ -3732,7 +3732,7 @@ static void gsmld_write_wakeup(struct tty_struct *tty)
 /**
  *	gsmld_read		-	read function for tty
  *	@tty: tty device
- *	@file: file object
+ *	@iocb: the read's kiocb
  *	@buf: userspace buffer pointer
  *	@nr: size of I/O
  *	@cookie: unused
@@ -3746,7 +3746,7 @@ static void gsmld_write_wakeup(struct tty_struct *tty)
  *	This code must be sure never to sleep through a hangup.
  */
 
-static ssize_t gsmld_read(struct tty_struct *tty, struct file *file, u8 *buf,
+static ssize_t gsmld_read(struct tty_struct *tty, struct kiocb *iocb, u8 *buf,
 			  size_t nr, void **cookie, unsigned long offset)
 {
 	return -EOPNOTSUPP;
@@ -3755,7 +3755,7 @@ static ssize_t gsmld_read(struct tty_struct *tty, struct file *file, u8 *buf,
 /**
  *	gsmld_write		-	write function for tty
  *	@tty: tty device
- *	@file: file object
+ *	@iocb: the write's kiocb
  *	@buf: userspace buffer pointer
  *	@nr: size of I/O
  *
@@ -3766,7 +3766,7 @@ static ssize_t gsmld_read(struct tty_struct *tty, struct file *file, u8 *buf,
  *	avoids pain user side.
  */
 
-static ssize_t gsmld_write(struct tty_struct *tty, struct file *file,
+static ssize_t gsmld_write(struct tty_struct *tty, struct kiocb *iocb,
 			   const u8 *buf, size_t nr)
 {
 	struct gsm_mux *gsm = tty->disc_data;
diff --git a/drivers/tty/n_hdlc.c b/drivers/tty/n_hdlc.c
index 895b850a5950..ada7ce329929 100644
--- a/drivers/tty/n_hdlc.c
+++ b/drivers/tty/n_hdlc.c
@@ -414,7 +414,7 @@ static void n_hdlc_tty_receive(struct tty_struct *tty, const u8 *data,
  *
  * Returns the number of bytes returned or error code.
  */
-static ssize_t n_hdlc_tty_read(struct tty_struct *tty, struct file *file,
+static ssize_t n_hdlc_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 			       u8 *kbuf, size_t nr, void **cookie,
 			       unsigned long offset)
 {
@@ -435,7 +435,7 @@ static ssize_t n_hdlc_tty_read(struct tty_struct *tty, struct file *file,
 			ret = -EIO;
 			break;
 		}
-		if (tty_hung_up_p(file))
+		if (tty_hung_up_p(iocb->ki_filp))
 			break;
 
 		set_current_state(TASK_INTERRUPTIBLE);
@@ -445,7 +445,7 @@ static ssize_t n_hdlc_tty_read(struct tty_struct *tty, struct file *file,
 			break;
 
 		/* no data */
-		if (tty_io_nonblock(tty, file)) {
+		if (tty_io_nonblock(tty, iocb)) {
 			ret = -EAGAIN;
 			break;
 		}
@@ -501,13 +501,13 @@ static ssize_t n_hdlc_tty_read(struct tty_struct *tty, struct file *file,
 /**
  * n_hdlc_tty_write - write a single frame of data to device
  * @tty: pointer to associated tty device instance data
- * @file: pointer to file object data
+ * @iocb: the write's kiocb
  * @data: pointer to transmit data (one frame)
  * @count: size of transmit frame in bytes
  *
  * Returns the number of bytes written (or error code).
  */
-static ssize_t n_hdlc_tty_write(struct tty_struct *tty, struct file *file,
+static ssize_t n_hdlc_tty_write(struct tty_struct *tty, struct kiocb *iocb,
 				const u8 *data, size_t count)
 {
 	struct n_hdlc *n_hdlc = tty->disc_data;
@@ -533,7 +533,7 @@ static ssize_t n_hdlc_tty_write(struct tty_struct *tty, struct file *file,
 		if (tbuf)
 			break;
 
-		if (tty_io_nonblock(tty, file)) {
+		if (tty_io_nonblock(tty, iocb)) {
 			error = -EAGAIN;
 			break;
 		}
diff --git a/drivers/tty/n_null.c b/drivers/tty/n_null.c
index 5a429d923eb3..887ad9e3ef6b 100644
--- a/drivers/tty/n_null.c
+++ b/drivers/tty/n_null.c
@@ -10,13 +10,13 @@
  *  Copyright (C) Intel 2017
  */
 
-static ssize_t n_null_read(struct tty_struct *tty, struct file *file, u8 *buf,
+static ssize_t n_null_read(struct tty_struct *tty, struct kiocb *iocb, u8 *buf,
 			   size_t nr, void **cookie, unsigned long offset)
 {
 	return -EOPNOTSUPP;
 }
 
-static ssize_t n_null_write(struct tty_struct *tty, struct file *file,
+static ssize_t n_null_write(struct tty_struct *tty, struct kiocb *iocb,
 			    const u8 *buf, size_t nr)
 {
 	return -EOPNOTSUPP;
diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
index e6a0f5b40d0a..0279ad5f0db9 100644
--- a/drivers/tty/n_tty.c
+++ b/drivers/tty/n_tty.c
@@ -2076,9 +2076,9 @@ static void canon_skip_eof(struct n_tty_data *ldata)
 /**
  * job_control		-	check job control
  * @tty: tty
- * @file: file handle
+ * @iocb: the read's kiocb
  *
- * Perform job control management checks on this @file/@tty descriptor and if
+ * Perform job control management checks on this @iocb/@tty descriptor and if
  * appropriate send any needed signals and return a negative error code if
  * action should be taken.
  *
@@ -2087,8 +2087,10 @@ static void canon_skip_eof(struct n_tty_data *ldata)
  *  * current->signal->tty check is safe
  *  * ctrl.lock to safely reference @tty->ctrl.pgrp
  */
-static int job_control(struct tty_struct *tty, struct file *file)
+static int job_control(struct tty_struct *tty, struct kiocb *iocb)
 {
+	struct file *file = iocb->ki_filp;
+
 	/* Job control check -- must be done at start and after
 	   every sleep (POSIX.1 7.1.1.4). */
 	/* NOTE: not yet done after every sleep pending a thorough
@@ -2134,12 +2136,12 @@ static ssize_t n_tty_continue_cookie(struct tty_struct *tty, u8 *kbuf,
 	return kb - kbuf;
 }
 
-static int n_tty_wait_for_input(struct tty_struct *tty, struct file *file,
+static int n_tty_wait_for_input(struct tty_struct *tty, struct kiocb *iocb,
 				struct wait_queue_entry *wait, long *timeout)
 {
 	if (test_bit(TTY_OTHER_CLOSED, &tty->flags))
 		return -EIO;
-	if (tty_hung_up_p(file))
+	if (tty_hung_up_p(iocb->ki_filp))
 		return 0;
 	/*
 	 * Abort readers for ttys which never actually get hung up.
@@ -2149,7 +2151,7 @@ static int n_tty_wait_for_input(struct tty_struct *tty, struct file *file,
 		return 0;
 	if (!*timeout)
 		return 0;
-	if (tty_io_nonblock(tty, file))
+	if (tty_io_nonblock(tty, iocb))
 		return -EAGAIN;
 	if (signal_pending(current))
 		return -ERESTARTSYS;
@@ -2181,7 +2183,7 @@ static int n_tty_wait_for_input(struct tty_struct *tty, struct file *file,
  *	claims non-exclusive termios_rwsem;
  *	publishes read_tail
  */
-static ssize_t n_tty_read(struct tty_struct *tty, struct file *file, u8 *kbuf,
+static ssize_t n_tty_read(struct tty_struct *tty, struct kiocb *iocb, u8 *kbuf,
 			  size_t nr, void **cookie, unsigned long offset)
 {
 	struct n_tty_data *ldata = tty->disc_data;
@@ -2197,14 +2199,14 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct file *file, u8 *kbuf,
 	if (*cookie)
 		return n_tty_continue_cookie(tty, kbuf, nr, cookie);
 
-	retval = job_control(tty, file);
+	retval = job_control(tty, iocb);
 	if (retval < 0)
 		return retval;
 
 	/*
 	 *	Internal serialization of reads.
 	 */
-	if (file->f_flags & O_NONBLOCK) {
+	if (iocb->ki_filp->f_flags & O_NONBLOCK) {
 		if (!mutex_trylock(&ldata->atomic_read_lock))
 			return -EAGAIN;
 	} else {
@@ -2250,7 +2252,7 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct file *file, u8 *kbuf,
 			tty_buffer_flush_work(tty->port);
 			down_read(&tty->termios_rwsem);
 			if (!input_available_p(tty, 0)) {
-				int ret = n_tty_wait_for_input(tty, file, &wait,
+				int ret = n_tty_wait_for_input(tty, iocb, &wait,
 							       &timeout);
 				if (ret <= 0) {
 					retval = ret;
@@ -2315,7 +2317,7 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct file *file, u8 *kbuf,
 /**
  * n_tty_write		-	write function for tty
  * @tty: tty device
- * @file: file object
+ * @iocb: the write's kiocb
  * @buf: userspace buffer pointer
  * @nr: size of I/O
  *
@@ -2332,9 +2334,10 @@ static ssize_t n_tty_read(struct tty_struct *tty, struct file *file, u8 *kbuf,
  *	 (note that the process_output*() functions take this lock themselves)
  */
 
-static ssize_t n_tty_write(struct tty_struct *tty, struct file *file,
+static ssize_t n_tty_write(struct tty_struct *tty, struct kiocb *iocb,
 			   const u8 *buf, size_t nr)
 {
+	struct file *file = iocb->ki_filp;
 	const u8 *b = buf;
 	DEFINE_WAIT_FUNC(wait, woken_wake_function);
 	ssize_t num, retval = 0;
@@ -2398,7 +2401,7 @@ static ssize_t n_tty_write(struct tty_struct *tty, struct file *file,
 		}
 		if (!nr)
 			break;
-		if (tty_io_nonblock(tty, file)) {
+		if (tty_io_nonblock(tty, iocb)) {
 			retval = -EAGAIN;
 			break;
 		}
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 150052f6d9db..891402a0834c 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -835,7 +835,7 @@ static void tty_update_time(struct tty_struct *tty, bool mtime)
  * ldisc maintains state for and needs to free.
  */
 static ssize_t iterate_tty_read(struct tty_ldisc *ld, struct tty_struct *tty,
-				struct file *file, struct iov_iter *to)
+				struct kiocb *iocb, struct iov_iter *to)
 {
 	void *cookie = NULL;
 	unsigned long offset = 0;
@@ -846,7 +846,7 @@ static ssize_t iterate_tty_read(struct tty_ldisc *ld, struct tty_struct *tty,
 	do {
 		ssize_t size = min(count, sizeof(kernel_buf));
 
-		size = ld->ops->read(tty, file, kernel_buf, size, &cookie, offset);
+		size = ld->ops->read(tty, iocb, kernel_buf, size, &cookie, offset);
 		if (!size)
 			break;
 
@@ -921,7 +921,7 @@ static ssize_t tty_read(struct kiocb *iocb, struct iov_iter *to)
 		return hung_up_tty_read(iocb, to);
 	ret = -EIO;
 	if (ld->ops->read)
-		ret = iterate_tty_read(ld, tty, file, to);
+		ret = iterate_tty_read(ld, tty, iocb, to);
 	tty_ldisc_deref(ld);
 
 	if (ret > 0)
@@ -952,12 +952,12 @@ int tty_write_lock(struct tty_struct *tty, bool ndelay)
  * denial-of-service type attacks
  */
 static ssize_t iterate_tty_write(struct tty_ldisc *ld, struct tty_struct *tty,
-				 struct file *file, struct iov_iter *from)
+				 struct kiocb *iocb, struct iov_iter *from)
 {
 	size_t chunk, count = iov_iter_count(from);
 	ssize_t ret, written = 0;
 
-	ret = tty_write_lock(tty, file->f_flags & O_NDELAY);
+	ret = tty_write_lock(tty, iocb->ki_filp->f_flags & O_NDELAY);
 	if (ret < 0)
 		return ret;
 
@@ -1005,7 +1005,7 @@ static ssize_t iterate_tty_write(struct tty_ldisc *ld, struct tty_struct *tty,
 		if (copy_from_iter(tty->write_buf, size, from) != size)
 			break;
 
-		ret = ld->ops->write(tty, file, tty->write_buf, size);
+		ret = ld->ops->write(tty, iocb, tty->write_buf, size);
 		if (ret <= 0)
 			break;
 
@@ -1034,8 +1034,9 @@ static ssize_t iterate_tty_write(struct tty_ldisc *ld, struct tty_struct *tty,
 	return ret;
 }
 
-static ssize_t file_tty_write(struct file *file, struct kiocb *iocb, struct iov_iter *from)
+static ssize_t file_tty_write(struct kiocb *iocb, struct iov_iter *from)
 {
+	struct file *file = iocb->ki_filp;
 	struct tty_struct *tty = file_tty(file);
 	struct tty_ldisc *ld;
 	ssize_t ret;
@@ -1053,7 +1054,7 @@ static ssize_t file_tty_write(struct file *file, struct kiocb *iocb, struct iov_
 	if (!ld->ops->write)
 		ret = -EIO;
 	else
-		ret = iterate_tty_write(ld, tty, file, from);
+		ret = iterate_tty_write(ld, tty, iocb, from);
 	tty_ldisc_deref(ld);
 	return ret;
 }
@@ -1074,7 +1075,7 @@ static ssize_t file_tty_write(struct file *file, struct kiocb *iocb, struct iov_
  */
 static ssize_t tty_write(struct kiocb *iocb, struct iov_iter *from)
 {
-	return file_tty_write(iocb->ki_filp, iocb, from);
+	return file_tty_write(iocb, from);
 }
 
 ssize_t redirected_tty_write(struct kiocb *iocb, struct iov_iter *iter)
@@ -1088,12 +1089,14 @@ ssize_t redirected_tty_write(struct kiocb *iocb, struct iov_iter *iter)
 
 	/*
 	 * We know the redirected tty is just another tty, we can
-	 * call file_tty_write() directly with that file pointer.
+	 * call file_tty_write() directly with a kiocb for that file.
 	 */
 	if (p) {
+		struct kiocb riocb;
 		ssize_t res;
 
-		res = file_tty_write(p, iocb, iter);
+		kiocb_clone(&riocb, iocb, p);
+		res = file_tty_write(&riocb, iter);
 		fput(p);
 		return res;
 	}
diff --git a/include/linux/tty.h b/include/linux/tty.h
index 833bb7b97ceb..3f95238aa0c4 100644
--- a/include/linux/tty.h
+++ b/include/linux/tty.h
@@ -320,9 +320,9 @@ enum tty_struct_flags {
 	TTY_LDISC_HALTED,
 };
 
-static inline bool tty_io_nonblock(struct tty_struct *tty, struct file *file)
+static inline bool tty_io_nonblock(struct tty_struct *tty, struct kiocb *iocb)
 {
-	return file->f_flags & O_NONBLOCK ||
+	return iocb->ki_filp->f_flags & O_NONBLOCK ||
 		test_bit(TTY_LDISC_CHANGING, &tty->flags);
 }
 
diff --git a/include/linux/tty_ldisc.h b/include/linux/tty_ldisc.h
index d227a58e3e49..b037d2a4ed8e 100644
--- a/include/linux/tty_ldisc.h
+++ b/include/linux/tty_ldisc.h
@@ -89,8 +89,8 @@ int ldsem_down_write_nested(struct ld_semaphore *sem, int subclass,
  *
  *	Optional.
  *
- * @read: [TTY] ``ssize_t ()(struct tty_struct *tty, struct file *file, u8 *buf,
- *		size_t nr)``
+ * @read: [TTY] ``ssize_t ()(struct tty_struct *tty, struct kiocb *iocb, u8 *buf,
+ *		size_t nr, void **cookie, unsigned long offset)``
  *
  *	This function is called when the user requests to read from the @tty.
  *	The line discipline will return whatever characters it has buffered up
@@ -100,7 +100,7 @@ int ldsem_down_write_nested(struct ld_semaphore *sem, int subclass,
  *
  *	Optional: %EIO unless provided. Can sleep.
  *
- * @write: [TTY] ``ssize_t ()(struct tty_struct *tty, struct file *file,
+ * @write: [TTY] ``ssize_t ()(struct tty_struct *tty, struct kiocb *iocb,
  *		 const u8 *buf, size_t nr)``
  *
  *	This function is called when the user requests to write to the @tty.
@@ -237,9 +237,9 @@ struct tty_ldisc_ops {
 	int	(*open)(struct tty_struct *tty);
 	void	(*close)(struct tty_struct *tty);
 	void	(*flush_buffer)(struct tty_struct *tty);
-	ssize_t	(*read)(struct tty_struct *tty, struct file *file, u8 *buf,
+	ssize_t	(*read)(struct tty_struct *tty, struct kiocb *iocb, u8 *buf,
 			size_t nr, void **cookie, unsigned long offset);
-	ssize_t	(*write)(struct tty_struct *tty, struct file *file,
+	ssize_t	(*write)(struct tty_struct *tty, struct kiocb *iocb,
 			 const u8 *buf, size_t nr);
 	int	(*ioctl)(struct tty_struct *tty, unsigned int cmd,
 			unsigned long arg);
diff --git a/net/nfc/nci/uart.c b/net/nfc/nci/uart.c
index aa20e8603f32..1a74303522c5 100644
--- a/net/nfc/nci/uart.c
+++ b/net/nfc/nci/uart.c
@@ -344,14 +344,14 @@ static int nci_uart_tty_ioctl(struct tty_struct *tty, unsigned int cmd,
 }
 
 /* We don't provide read/write/poll interface for user space. */
-static ssize_t nci_uart_tty_read(struct tty_struct *tty, struct file *file,
+static ssize_t nci_uart_tty_read(struct tty_struct *tty, struct kiocb *iocb,
 				 u8 *buf, size_t nr, void **cookie,
 				 unsigned long offset)
 {
 	return 0;
 }
 
-static ssize_t nci_uart_tty_write(struct tty_struct *tty, struct file *file,
+static ssize_t nci_uart_tty_write(struct tty_struct *tty, struct kiocb *iocb,
 				  const u8 *data, size_t count)
 {
 	return 0;

-- 
2.55.0

