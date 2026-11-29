Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963405;
	b=NTpV2qqWT4D3oebPBlCAMTfQpCtO0ZYfBzKtDgqzhGPuja4H87DKS54mNvbj/iAWksS2
	 DcLGVywVJ6fx3yIxzvtwJNCSDKye6w5cuvmJlfBGEtQR6EbjLBcKjk2bghOU2qUkg4J/6
	 HOaoY99QUkfqjmrclS/rXGzGBKkOBZSe7z4vctQc/T8rEMjiqv4de5jdKjToBq80Zvx08
	 jZUnEQSK1I12OcUEtS09IWECKGOatI4/6/MIMNg9S+9HzgkJ6cYq0W5lo/q7c4LOVgUid
	 WGVKVmvFrI+NoBkBIyJinwbkD4Ygx9grv0rsP2S3h5tGLu07m9CPLzgUEcV/r0r5AcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F/lXETsMHWwhL/Se3RBj7YCJPhpcu1kDGvtDS5Jmq2Y=;
	b=HxcRNnPF57sKNV5BF4xmDPb5WtIdWNSNrE9iHSdbrSkOmvcX6wFhaKjXvjprnWbkT2t3
	 qAe3hAhNAO63mHM5+MQCm3Rc3cTmkbrC1MDQWackrxOCxHQVqyF1hAgE2rorfsvBig59P
	 XChnrTfnl5MHqyCar5pqew4YL5Lnq0jTKofyDiGObLOOFeP808mwBHatUaGrwk/p9P4gA
	 ViaUZMzaRmA1jQWBJQ3QRsF/Q32jKdVAex2s+G4Url9hiRIMR+gJR3hIoKOoQVXrJVsJe
	 ZeR5nE8987wzmrdnSdDT1JFmOc+QMB0b4j4nvQvh5wFUMvQJtRXai5Gz4ekVDOUmPvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fFL8ZtKm;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C114B606A688
	for <linux-ppp@vger.kernel.org>; Sun, 29 Nov 2026 14:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C114B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=fFL8ZtKm
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5126505cb3so1264447566b.0
        for <linux-ppp@vger.kernel.org>; Sun, 29 Nov 2026 06:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963403; x=1796568203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/lXETsMHWwhL/Se3RBj7YCJPhpcu1kDGvtDS5Jmq2Y=;
        b=fFL8ZtKm5i6f4AZ+/dh/ncbF7LIK/MDx9kNsK1W0xbKr/jvctpq/jT8fbek3bzg492
         NRndwsOqLoNr7P/WV2klQMXjMVVP5YPf3p8c7xWdV/aISWDphbfzeCTOR6CUIkPys+Hy
         6Irr1UmBHtmDNoq1HMwWJU9bFJ9VqKjuMAxSDG1t0iqKAdw0wtZl+z/zE1Z9/xCMTimp
         4tV5K8JrrIL6iygO8DWB/lMlCKMZZadeq76qGokqoLbyss+z6bN1oSFCs46KzzpWum2J
         cNiaMddRAwvzXbCshBM+kXop1GeU3zw4pFNzsPF5dLB8Ht96SLWRw3Q8iP1vC4+SglBs
         YnSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963403; x=1796568203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F/lXETsMHWwhL/Se3RBj7YCJPhpcu1kDGvtDS5Jmq2Y=;
        b=Uw7mPIL4qDZDpyTxJE9CrEfTFiiUfC8fZKpC5XhWP6jdn5TZjkdQFCK4/wcOvuqw4e
         4CXxYMptRI37e3Ywdg+N39YcIwnzyDLGkhpvc0iStimSnXwqxHXP30ELALULRf+9gakp
         A4NeNi5e25bkpzqgXq92uACyzTBATjMFsU0lXES1Cc1Ei28wS97Qw8Kc5vzzFq60B6NR
         rs16LiDwphHSoSUcpK4DH+2bwbyDbq9vaMuXfc/KYi92QPnyR7YfrJTOxYkxlWe5itrO
         oyTFV90j8tHhEjtpN1T8s5k7Sf/cFJjvkoRzqd8RDWj/ZBhmg1SFCFdKGRYK51BuKTvt
         Jujw==
X-Forwarded-Encrypted: i=1; AL+hErFBi3dgnZogCrnDgkOjXG6iKuRI8ZVW2WOAjg2aLwqH7GVgHNi/xiEIjn+j1wFlYllyCnwkituQBho=@vger.kernel.org
X-Gm-Message-State: APuU4Z9E1uMP5VBDUhvqrdlYKdhk7s3Ae7edbAAg1ZifDbGvWJ1r1eS2
	G30XEAdZxd3o6URugXb0w83CJIIXv/0zKMSgR49BBLmmveyRW+c/3+dayfb4U3cW6Q==
X-Gm-Gg: AZFdTZd3Nuqpm7ZymIPqAbsq7oMtoB2KvCeFz8Mh7ggl/aagN0dOHuFubTKZTWen2Uj
	fFk729SpkAFW3XPjWW7DplBAteBVzWGjJrlKRO0avhuyt1k7ZagKlPrwfULyjCiPSfqH12gJqol
	AgwEE/fuYQwKp+Ha9TOT5elTSk/QLl9mu1SiQ347rpwlGtOpeR6r0Zv+SmCaApbTQAS5wT5/Q+w
	TZzyj2BHxiFKtEdUpivHq2MRLdalnoKRFS3jVqrKihM6KPN88+fAVfR7Al9l7UmmOQG15S0JXoF
	yTYzGSgXouR5AtTdOc1qlHCwyZY3PwkNI7wavT0nRII7UdbCmN9cvcd+c3oBciPyC+SX/rUflzk
	6lr29jR75yXDiDIxVIzkku/RhTXnuaWAispPUIPtBpA3Gph4asBwK98KOnZ9Oe97Wcfq8o/O1eN
	KsOvZysSVFxnaxRAQwFfu0etD55KCNw57C/7nRQ9txhBn1Gt3XGW7JOl5COYMfUoAPxclfozzRt
	R6w5g4wX/vVcfF7SnpJduMfIns7mPv5JiuDpVBZX3ab9a9SWvpNcB1+N8dwduiWPGVS45Jcb+ek
	W3ijxU5UaJKpSP+T4EyQZgN3IORFjcg/hPtfM1JkfIoacjPeMCcbLA0abvN60Mm+AIPPr8SzS2r
	szYgWBCD7dPgV19Slr6IPwv+2M4jEmZbKuiX7uSI5NFnk89jKs5f5vrwWFS0naVaRQL/Xvbwgd3
	1WFbAewCFJR1e5rFxQFfUWTztcvHWP6g0yIy79kMXBbdohdqeJVZOHphgX2Kqx3ahdpGUC5T/ye
	uXCJexXE9bYV1uKqn0+tCXB/Ai4FdgX8oyaprZqt3eiK4PEcjEAnpM2dL2E+F4UlDiXXElgKmeu
	9RapCoIx0ANT
X-Received: by 2002:a17:907:b053:20b0:c46:7645:86c with SMTP id a640c23a62f3a-c513acaf9dbmr1773838866b.47.1795963403232;
        Sun, 29 Nov 2026 06:43:23 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1057883266b.35.2026.11.29.06.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:43:22 -0800 (PST)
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
Subject: [PATCH net-next 2/3] pppoe: transmit without the PPP channel lock
Date: Sun, 29 Nov 2026 15:43:18 +0100
Message-ID: <20261129144319.1489366-3-julius@bairaktaris.de>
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

pppoe_xmit() reads the session's device, session ID and peer address,
which are set before the channel is registered and stay valid until
pppox_unbind_sock() has unregistered it, and hands the frame to
dev_queue_xmit(). It never refuses a frame. Set lockless_xmit, so that
ppp_generic calls it from several CPUs at once without the channel lock.

pppoe_release() and pppoe_unbind_sock_work() clear pppoe_dev before
they unbind the socket, while frames may still be sent, so annotate
those stores and load the pointer once with READ_ONCE().

With one iperf3 TCP stream per CPU over PPPoE on a veth in a 4-CPU KVM
guest with lock_stat, ppp->wlock was contended in 805475 of 3245131 and
in 530957 of 2517080 acquisitions before this series (two boots, three
10 s runs each). With it, a kprobe on ppp_push() counted no call while
pppoe_xmit() sent 2684816 and 2316508 frames, and lock_stat lists no
acquisition of ppp->wlock or of the channel's downl.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
 drivers/net/ppp/pppoe.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ppp/pppoe.c b/drivers/net/ppp/pppoe.c
index de6edc31790f..f14ed72eb9d5 100644
--- a/drivers/net/ppp/pppoe.c
+++ b/drivers/net/ppp/pppoe.c
@@ -400,7 +400,7 @@ static void pppoe_unbind_sock_work(struct work_struct *work)
 	lock_sock(sk);
 	if (po->pppoe_dev) {
 		dev_put(po->pppoe_dev);
-		po->pppoe_dev = NULL;
+		WRITE_ONCE(po->pppoe_dev, NULL);
 	}
 	pppox_unbind_sock(sk);
 	release_sock(sk);
@@ -523,7 +523,7 @@ static int pppoe_release(struct socket *sock)
 
 	if (po->pppoe_dev) {
 		dev_put(po->pppoe_dev);
-		po->pppoe_dev = NULL;
+		WRITE_ONCE(po->pppoe_dev, NULL);
 	}
 
 	pppox_unbind_sock(sk);
@@ -639,6 +639,7 @@ static int pppoe_connect(struct socket *sock, struct sockaddr_unsized *uservaddr
 		po->chan.ops = &pppoe_chan_ops;
 		po->chan.direct_xmit = true;
 		po->chan.xmit_offload = true;
+		po->chan.lockless_xmit = true;
 
 		error = ppp_register_net_channel(dev_net(dev), &po->chan);
 		if (error) {
@@ -814,7 +815,7 @@ static int pppoe_xmit(struct ppp_channel *chan, struct sk_buff *skb)
 {
 	struct sock *sk = chan->private;
 	struct pppox_sock *po = pppox_sk(sk);
-	struct net_device *dev = po->pppoe_dev;
+	struct net_device *dev = READ_ONCE(po->pppoe_dev);
 	struct pppoe_hdr *ph;
 	int data_len = skb->len;
 
-- 
2.53.0

