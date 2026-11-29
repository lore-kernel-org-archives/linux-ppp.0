Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963404;
	b=gkIjvbGbO8WHeJS08m3ENFQpB94aIk6ZpRRHpSj4RbDSOo7tz/38U3v8lD05eFxyDqMO
	 KJehA+kG8EGBQtnZOkhagn6G74nvTSpAh4AT3enL5U6OTP/Yyb8ddTtBfhK/c4hS0nryw
	 8oWFfug6VeTaWLUyHVjQkFP6Wyf532IAwUteB7C4+xk2gKo7vmD+dqCzoKUEpFk0pn9I7
	 aZtBhphPo8qJzeAkj+NsP0zh/MR1E95uYRL+ZQVmwFMegdpnAade8rpBuzNey3pP8UdJd
	 Mvwz81SbXQgvDTe9PS3ijAFaZDMF2t+ZkCKZFBedePqVRq1DjQkdEO9ZaG9iNG8zDUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hsAis5JhA/M07rzbmmlLycPRSpi99nLCcydGTKvZm3M=;
	b=C/3oUnYVO7P8eRkGcDgZytjyB/7BrqpA1X3GDz4VLIeA/ybe7qArk2kNDCjaDe+3BWtV
	 6CWTdRuSgEB2GT3YCV8XnxfohfuT3mKaMuK8qqkW92JYMrDroW2XeAWQ5GJsBUnv7Z/lV
	 EOiVUrkuTEcV/VyQ8DwKjYr2mT6rQdJXCxEZLnQvYrBg5uxtz2E+0uy+SwL+f04EsEWPP
	 j7xqoTOe1LFUmMk7uWvAaLZSIshHAcaAU8GO/N92svFlGhfmcp+a2CHZcoDg3N7ChTggx
	 imP5SIf6T1V20vCXbI42ieS138C8qAT5HpLxvo7X5to9jsbcGL4dug4s7bXLwg0q+hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=duQCDDK5;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F3E606A329
	for <linux-ppp@vger.kernel.org>; Sun, 29 Nov 2026 14:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F3E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=duQCDDK5
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c51a02ad3acso759061266b.1
        for <linux-ppp@vger.kernel.org>; Sun, 29 Nov 2026 06:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963402; x=1796568202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hsAis5JhA/M07rzbmmlLycPRSpi99nLCcydGTKvZm3M=;
        b=duQCDDK5mCGiQ10NdU+JNQLv4VYd2MhXQOppNkqLG5FRv44m47Ljf8IQ1UzZYLHg27
         HuoL/LMNsWByY70tPeUQtlp89N0DIg9JSRPz0IcQv6tTBj5Gs7BhToveUzVq5nBsMLo3
         gP4TOUN//6T06K4a8RaAqghEccEGNRMcd30A5V8DCUYGtlvcoxtkkAO9UUBOiAaerEgn
         08RrHGvrjPqRHuVL8ndxlbCKu+HGiekDmm5rK+G/tuF5bCR4XLqzebiK8y4N1oRztsJS
         6Vbexn/lySnGBBRIaXbHe8F2gwpVAybA2iIuQOp2GFBDc3SB9EkmYuOVoFT9xVIlLHAB
         11mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963402; x=1796568202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hsAis5JhA/M07rzbmmlLycPRSpi99nLCcydGTKvZm3M=;
        b=FXLi2vEaJeafqrbq+AipTojnZzEa5tTD9n2XxFo9QPgpTS8Se1c6ic7xuHC+akWaZ7
         WmT1qCplyyi5ABj5zcph+UTj9Ot4rnsCvMaTpzXKhfd4zPGhG//OuW/t4ia8pxCShFc0
         q5EJgHG0ZI6p4lRrdZfGTagN8Ni7jxVQuug4w2wqsm5mMFy1synaKIcX+MzZDH87nZJI
         /O8o5QQfbq3wpva1g9gMBO3jziQkxH7nAQuNblMmSDq5PJ+/86rt8f1Wpi7Bwe7OJOJA
         pHY/32Arj+4VJORJyKqqRaFneBUaQ0wSkWP1fgtoaarmfMfp4sxZIEU9RHKloU8q0jJk
         13UA==
X-Forwarded-Encrypted: i=1; AL+hErHT5RgjM0T1AHns7++uAWinGJgKQta/b+r5jP8xf2ToSTZaMQIITNFt98tVWUNmnGCcXNzm/7sXfEg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KPhOB/n/nIClq6oJCKdFi6Ti+uQD2vYYSrSNmfbLASTv1Zvwi
	gvMJIVqLri8Hmsi8Lr8pegz8nrw6ornAjwcypeJo7G/+vMuFz5ltsdfIuN+uXLH3sw==
X-Gm-Gg: AZFdTZeEoYXMB0OIVjtSJMvQV4r4kGygRvMa1oDNdhL+h/SDy6A4YC7U97hzNiBXNo1
	/rv0QvpLCNWI8LDHfIomqbZbQ70zXCaLqzCKDIuik4trx4gjX8hFJcnQMP72BDdzA5R8wFRrIin
	rwvCNh8sPlB9v2rAoe1h2hmq5Gvq5P7prmMXxaJcoXYFfp0sgXgakdB9POYlgCQ4OSqwTRrgFD6
	22fLjHL1tdaEe9wNsZ549DtaXLf8/27RiM74Qf/JlsFaxxgPlqFG1RpPAwAwhMH35/CBrPldUFK
	aPM3muECk7HQ8xxVVO0INHFCxBK6UFQUMNMgQ0JZTJZLnUXrMBGach96lGt2B/V+qqSCdYB/YMM
	ovNhKNSQmIYi8l1CtVGOBHV2jQ8ecvLo9uTcU7boSrKgHiv1YHY85RPCRrGIzFaFldQe9DTJmt2
	5J3SBy/9uG+1dYTpKv93wLF7Fh3UFoEIBnyFHD1FD8CnxTYXMo8THzMxkyJ9UHclCIHoJ5EtQ2t
	9Cdq/xfQOqldmB89CC7QUMbAN/cDOOOKks9/4A7uA5VAbKcso9xlX34dcX9gYJwTo98d0rS/zm2
	33B613svt5bMOasqQtMShDpDxDCZOmd/UMRUgyXTNrD7tZuASCvz4/bcGOcGC1pjBT6bXIO7Pr0
	PQT8y+9yyk0g3yS7//SiFt75llWK/M2vjPXn3ry99QowJ9tQ9SBro7AFZSU0njU/0wu6p5wXDEP
	s3dzJYrjnfMa02Nejwh7DB1V0iElf7UgbWWELl69hDs+oHTpLAIwmbU/idN6tXn/sNw9xEl6efE
	TZxnVp8G9MjfHSv/qgAiZDKCMRPYCLSQJ42ZrqjBO8OnK9N2VZjdb36lTpoT/FzOcRnIqYnA/Vz
	1vI3lKEO0ZyG
X-Received: by 2002:a17:907:2da6:b0:c51:3c8f:55e8 with SMTP id a640c23a62f3a-c5188abe2d8mr1663413066b.46.1795963401661;
        Sun, 29 Nov 2026 06:43:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1057883266b.35.2026.11.29.06.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:21 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	Guillaume Nault <gnault@redhat.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Haoli Zhang <26031212468@stu.xidian.edu.cn>,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next 1/3] ppp: transmit data frames without the unit and channel locks
Date: Sun, 29 Nov 2026 15:43:17 +0100
Message-ID: <20261129144319.1489366-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129144319.1489366-1-julius@bairaktaris.de>
References: <20261129144319.1489366-1-julius@bairaktaris.de>
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ppp_xmit_process() takes ppp->wlock and ppp_push() takes the channel's
downl for every frame, so CPUs that transmit on one PPP unit at the same
time run the channel's xmit and the lower device's transmit path one
frame at a time. The device is already LLTX and, on a direct_xmit
channel, IFF_NO_QUEUE, so these two locks are the only serialisation
left.

Send a data frame straight to the channel when none of the work done
under those locks applies: no multilink, no transmit compressor, no VJ
compression of the frame, no demand loopback, no filter and no backlog
on ppp->file.xq. A channel opts in with the new lockless_xmit flag,
which promises that its start_xmit can run concurrently and accepts
every frame. The channel is looked up under RCU, and
ppp_disconnect_channel() already waits for a grace period after it
removes the channel from ppp->channels. ppp_set_compress() now also
waits for one after it installs the first transmit compressor, so no
frame bypasses compression once CCP has started it. Control protocol
frames (protocol 0x8000 and above) keep the locked path, and last_xmit
is only written when jiffies has changed.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/ppp/ppp_generic.c | 85 ++++++++++++++++++++++++++++++++---
 include/linux/ppp_channel.h   |  1 +
 2 files changed, 79 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index bd5a7630f297..89a756ae3f4a 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -823,7 +823,7 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 		if (!(ppp->flags & SC_MULTILINK) && (val & SC_MULTILINK))
 			ppp->nextseq = 0;
 #endif
-		ppp->flags = val & SC_FLAG_BITS;
+		WRITE_ONCE(ppp->flags, val & SC_FLAG_BITS);
 		ppp_unlock(ppp);
 		if (cflags & SC_CCP_OPEN)
 			ppp_ccp_closed(ppp);
@@ -943,7 +943,7 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 		ppp_lock(ppp);
 		if (*which)
 			bpf_prog_destroy(*which);
-		*which = filter;
+		WRITE_ONCE(*which, filter);
 		ppp_unlock(ppp);
 		err = 0;
 		break;
@@ -1009,7 +1009,7 @@ static long ppp_compat_ioctl(struct file *file, unsigned int cmd, unsigned long
 			ppp_lock(ppp);
 			if (*which)
 				bpf_prog_destroy(*which);
-			*which = filter;
+			WRITE_ONCE(*which, filter);
 			ppp_unlock(ppp);
 			err = 0;
 			break;
@@ -1564,7 +1564,7 @@ static void ppp_dev_uninit(struct net_device *dev)
 	struct ppp_net *pn = ppp_pernet(ppp->ppp_net);
 
 	ppp_lock(ppp);
-	ppp->closing = 1;
+	WRITE_ONCE(ppp->closing, 1);
 	ppp_unlock(ppp);
 
 	mutex_lock(&pn->all_ppp_mutex);
@@ -1660,8 +1660,73 @@ static void ppp_xmit_flush(struct ppp *ppp)
 	netif_wake_queue(netdev_from_priv(ppp));
 }
 
+/*
+ * Send a data frame straight to the channel, without ppp->wlock and
+ * pch->downl, when none of the work done under those locks applies:
+ * no multilink, transmit compressor, VJ compression of this frame,
+ * demand loopback, filters or transmit backlog, and a channel whose
+ * start_xmit may run concurrently.
+ *
+ * A frame that saw the old flags of a concurrent PPPIOCSFLAGS is sent
+ * as if it had been sent just before the update; none of these frames
+ * touches VJ or multilink state.  Compression cannot start before
+ * ppp_set_compress() has installed a compressor and waited for a grace
+ * period, so no frame bypasses a running compressor.  The
+ * channel stays registered until ppp_disconnect_channel() has removed
+ * it from ppp->channels and waited for a grace period.
+ *
+ * Returns true if the frame was consumed.
+ */
+static bool ppp_xmit_lockless(struct ppp *ppp, struct sk_buff *skb)
+{
+	struct net_device *dev = netdev_from_priv(ppp);
+	unsigned int flags = READ_ONCE(ppp->flags);
+	unsigned long now = jiffies;
+	int proto = PPP_PROTO(skb);
+	struct ppp_channel *chan;
+	struct channel *pch;
+	bool ret = false;
+
+	if (proto >= 0x8000 ||
+	    (flags & (SC_MULTILINK | SC_LOOP_TRAFFIC)) ||
+	    (proto == PPP_IP && (flags & SC_COMP_TCP)) ||
+	    READ_ONCE(ppp->xc_state) || READ_ONCE(ppp->closing) ||
+	    !skb_queue_empty_lockless(&ppp->file.xq))
+		return false;
+#ifdef CONFIG_PPP_FILTER
+	if (READ_ONCE(ppp->pass_filter) || READ_ONCE(ppp->active_filter))
+		return false;
+#endif /* CONFIG_PPP_FILTER */
+
+	rcu_read_lock();
+	pch = list_first_or_null_rcu(&ppp->channels, struct channel, clist);
+	if (!pch)
+		goto out;
+	chan = pch->chan;
+	if (!chan->lockless_xmit)
+		goto out;
+
+	skb->dev = dev;
+	/* Do not dirty a cache line shared by all CPUs for every frame. */
+	if (READ_ONCE(ppp->last_xmit) != now)
+		WRITE_ONCE(ppp->last_xmit, now);
+	dev_sw_netstats_tx_add(dev, 1, skb->len - PPP_PROTO_LEN);
+
+	if (unlikely(!chan->direct_xmit && skb_linearize(skb)))
+		kfree_skb(skb);
+	else if (WARN_ON_ONCE(!chan->ops->start_xmit(chan, skb)))
+		kfree_skb(skb);
+	ret = true;
+out:
+	rcu_read_unlock();
+	return ret;
+}
+
 static void __ppp_xmit_process(struct ppp *ppp, struct sk_buff *skb)
 {
+	if (ppp_xmit_lockless(ppp, skb))
+		return;
+
 	ppp_xmit_lock(ppp);
 	if (unlikely(ppp->closing)) {
 		kfree_skb(skb);
@@ -3153,11 +3218,17 @@ ppp_set_compress(struct ppp *ppp, struct ppp_option_data *data)
 			ocomp = ppp->xcomp;
 			ostate = ppp->xc_state;
 			ppp->xcomp = cp;
-			ppp->xc_state = state;
+			WRITE_ONCE(ppp->xc_state, state);
 			ppp_xmit_unlock(ppp);
 			if (ostate) {
 				ocomp->comp_free(ostate);
 				module_put(ocomp->owner);
+			} else {
+				/* Compression can start with the next CCP
+				 * frame from pppd; let lockless senders that
+				 * saw no compressor finish first.
+				 */
+				synchronize_net();
 			}
 			err = 0;
 		} else
@@ -3285,11 +3356,11 @@ ppp_ccp_closed(struct ppp *ppp)
 	struct compressor *xcomp, *rcomp;
 
 	ppp_lock(ppp);
-	ppp->flags &= ~(SC_CCP_OPEN | SC_CCP_UP);
+	WRITE_ONCE(ppp->flags, ppp->flags & ~(SC_CCP_OPEN | SC_CCP_UP));
 	ppp->xstate = 0;
 	xcomp = ppp->xcomp;
 	xstate = ppp->xc_state;
-	ppp->xc_state = NULL;
+	WRITE_ONCE(ppp->xc_state, NULL);
 	ppp->rstate = 0;
 	rcomp = ppp->rcomp;
 	rstate = ppp->rc_state;
diff --git a/include/linux/ppp_channel.h b/include/linux/ppp_channel.h
index 15bc3aa4f171..a0de060623a1 100644
--- a/include/linux/ppp_channel.h
+++ b/include/linux/ppp_channel.h
@@ -44,6 +44,7 @@ struct ppp_channel {
 	int		speed;		/* transfer rate (bytes/second) */
 	bool		direct_xmit;	/* no qdisc, xmit directly */
 	bool		xmit_offload;	/* accepts GSO and CHECKSUM_PARTIAL skbs */
+	bool		lockless_xmit;	/* concurrent start_xmit, never 0 */
 };
 
 #ifdef __KERNEL__
-- 
2.53.0

