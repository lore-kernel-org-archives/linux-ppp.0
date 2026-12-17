Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498349;
	b=OhJqrJt9EqPqrKDY/fLDcq3pEDUXONRhAjPOFSIknn7hvl41hz+oH93gOqJsx2FSUPJc
	 cFNkIpvMabFrFZ4ruqwD31rp9ohlDIo12rWaTMPKjDilHo5SqjxR3xlhlqkysdiivg/7f
	 4pL7Y+ofS4SkAxAJsPdG1zlcEws5spJD45ruBe1z/3T1cuIptYnHkLi93iqy8hi7jVxyZ
	 U99FUAP0gDnlbgY5+as6Mi0F/c82wrXuDejrfW26MRHdStFDSyKduv9OslGLEs16+e6u8
	 plCevffsCdIvMo6yPJYbh/HUyU0NJ+ocqXyWjIJ+xIm1mSzhwSBQ6oLikVNC2zbxDMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=irzx0UIdvnHU2XPf3oH0znZuncs08koUo1p7FGoZBsw=;
	b=kYBRSpSeUaaegLCG8+PdvWt5DRft21rc02/x+p0CPK7RaH/QrmHfe87jl+toSe0mKVok
	 1AnA44sh+gnK8F66y6Gj0rxvoapG6OQTgq1wH+kEcldlkoWgQu5Z3qe91288mbIACizWC
	 sdjFBRbDpPnf8ZESW72b2wuHf2LNECTXJAGbwBvR2qK3zqN3CVjQwfzAFVlP9MDOTt2H8
	 nyrO3dpXRCV2Nm6yfoBwtxONq1LRW5/Z0EmPihBIW0TOghonPpMQQI4q1lMpUJVdMVUn7
	 zHCj3y9v5l7jAziJK12LW8xSz0ndMmZePTYzNwoNWcU10WO2Yj/L1qxXeUQbdAOFlVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3vhwh8j;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F5E606A32F
	for <linux-ppp@vger.kernel.org>; Thu, 17 Dec 2026 09:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F5E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3vhwh8j
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso705878eec.0
        for <linux-ppp@vger.kernel.org>; Thu, 17 Dec 2026 01:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498348; x=1798103148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=irzx0UIdvnHU2XPf3oH0znZuncs08koUo1p7FGoZBsw=;
        b=m3vhwh8jN0AD7NVplaG/9swMMCIlZHG7aM+qFJ9VJY76k9s35ixFJ23XWegwKtpLnX
         r6OThmRKOoAdlzzOAUftTlOnd4Dhyh0A+ftgwVdXOJ9vdRQ+572JwgM8QqBZtihTLErq
         qHh25HJKah61nrXlSkOX/ZMR+Q5L8SylPreZmhBqMQR/E4OyugbNUJYLHBS0h87G37Qn
         f6QKpBYPL1qBnayMsCXf7xuZ/WwSrsqWq1k8YbjcFRkr+RIctYoE8xxmBTDqu7ulsFAH
         3HDtJIvU8CwwtBK2V/Wcc3jMYBPSTlX7G3rGYnp/dWhqBRAYMUZUPcuOcWNiU7/tkWNg
         1ETg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498348; x=1798103148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=irzx0UIdvnHU2XPf3oH0znZuncs08koUo1p7FGoZBsw=;
        b=wNwrvpVd5ySILMLT/RE4HVx0fYJW16bm68vATxTcKABukv7t7L8+uwoVJKTxEJVDQo
         Rv4nX4ImD7yJ666rsTqa5CHdmcTHfRLfMpu9YHbcDz/wKwciKF5fAIq6Ll4qro5oJmCk
         orMA5xCNgMeXe0iLufkSpFBhn7aWK16MXafijNh/QWcDsmJzfHPAFU9GCzsrPiz1xPH/
         5Q3mQ53PUxH0MtZxKs93gWyKlQtXOgJErOmPOUVcW/FHrs6oLb3quZDbxbd6A4ILSdnv
         VeYHJRB0iILhGEN7bp9npFBXViYNIHw1expHm6qCBJRMlo3bS8/vyFlhvi53v+GrX14Z
         L7xg==
X-Forwarded-Encrypted: i=1; AL+hErF0uAu02ZUDColfklQRQA3LkvaarBWOms6/dnDjWfpG0n1k+VQrYX0EfASJPBm5kKnWj3xiAac9hWA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFwy32Mow3aGdoJ0pkj+r77CDx2ITfz1Vy8bvSJPzwornaQgbg
	2gMp4zqSkH3Q7fhFsh+Omr0ABUBVxWKTP28UqYzy7UBNBwGRuPqOihcF
X-Gm-Gg: AZFdTZfNvXAwmG+sNd+1UJAxeynzD3NhoPj5e2TGiH+arKfgBUN3/C32FemBN+u3Wjc
	2zK0rgdnOW3VLx6LqqGzBmMI7KjUBDpdRxa+jyc4l6CQkIcIKEMYkEM3Sbs6ShH6ga9uu89geRD
	tBZOyZZseBRxZMwHcTSEegpjC4y/4Ab8zXSBDSjJAOiHbxIfuRLJpcFR9ddfipl9C1gQ097l9QK
	k7zodiDxB9rFbOJPKBT023APLiVL6wkcItyd7tPVEodfhDydlfneu4wBtBA1UyP2cZIWpBLin/n
	HkWHybFgCCVTfXYsckdCqmF9o0V1eRi2/3S4bHil+miqWy2wf3s0OxEk0QOA8c9jme/QqSbZMkB
	iq2qkP3Z4OxWzpS05wmetkSMUBmxZQe8YgT4NpMJuoZ5NIGBJglg5k3WWE+zSnNUul0HqGzL6ch
	KgsF/ARmMn6kOsPwFuOJjgUpHca+kxzrB3BUY+0FzlO171XoX0mY3EuDwYdm/VD/5hCEt/qU4DR
	257FyLRXBlDHBuW/YFpOgeMNtcm3bDd0mkTIElLPpWNTUcMS2WEv6dy5r/POflmO9rCcyLEeqHj
	KLBPzqtvSZfmGUCPxp60EKPe6rzxrWdTFck2ZNJlBVDAFydJRyG0nKR67Y8KSV3w8kTVEHpUAho
	EtQ==
X-Received: by 2002:a05:7300:72c6:b0:377:678:2309 with SMTP id 5a478bee46e88-38a725c88b5mr1603464eec.15.1797498348421;
        Thu, 17 Dec 2026 01:05:48 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm6399718eec.23.2026.12.17.01.05.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:05:47 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Norbert Szetei <norbert@doyensec.com>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/2] ppp: serialize SIOCGPPPCSTATS with compressor changes
Date: Thu, 17 Dec 2026 09:05:27 +0000
Message-ID: <20261217090528.3993062-2-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217090528.3993062-1-zhangjiayi1014@gmail.com>
References: <20261217090528.3993062-1-zhangjiayi1014@gmail.com>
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

SIOCGPPPCSTATS reads the compressor statistics through ppp->xcomp and
ppp->xc_state, and through ppp->rcomp and ppp->rc_state for the
receive side. It holds only RTNL. PPPIOCSCOMPRESS and ppp_ccp_closed()
change these pointers and free the old state without RTNL, so both can
run at the same time.

This has two results. The stats ioctl can read a state that has just
been freed. It can also read the old ppp->xcomp before the change and
the new ppp->xc_state after it, and then call the stats function of one
compressor on the state of another. KASAN shows the second case, with
the Deflate stats function reading a BSD-Compress state:

  BUG: KASAN: slab-out-of-bounds in z_comp_stats+0x26/0x30
  Read of size 40 at addr ff11000026e292f8 by task racetest/4998
  Call Trace:
   z_comp_stats+0x26/0x30 drivers/net/ppp/ppp_deflate.c:269
   ppp_net_siocdevprivate+0x1ca/0x870 drivers/net/ppp/ppp_generic.c:1513
   dev_siocdevprivate net/core/dev_ioctl.c:505 [inline]
   dev_ifsioc+0xb6b/0x1330 net/core/dev_ioctl.c:619
   dev_ioctl+0x84c/0x1150 net/core/dev_ioctl.c:837
   sock_ioctl+0x75f/0x7f0 net/socket.c:1374
  Allocated by task 4997:
   bsd_alloc+0x1e1/0x470 drivers/net/ppp/bsd_comp.c:398
   ppp_set_compress+0x3d1/0x740 drivers/net/ppp/ppp_generic.c:3163
   ppp_ioctl+0x161f/0x1c00 drivers/net/ppp/ppp_generic.c:849

Norbert Szetei reported the use-after-free in June, with a patch that
takes ppp_lock() in the stats path [1]. Paolo Abeni did not want
statistics to block the transmit and receive paths, and suggested RCU
[2].

RCU does not fit this pair of pointers well. Both would have to move
into a new structure, and comp_free() and module_put() would have to
wait for a grace period.

ppp_mutex cannot be used either. The stats ioctl already holds RTNL,
and ppp_create_interface() takes ppp_mutex before RTNL.

Add a separate mutex. The stats ioctl takes it, and so do the two
places that replace or free the compressor state. The transmit and
receive paths do not take it.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Norbert Szetei <norbert@doyensec.com>
Link: https://lore.kernel.org/all/CF6F0CC7-C448-406B-8E24-2025AD585D18@doyensec.com/ [1]
Link: https://lore.kernel.org/all/f81d25c6-4b14-4e48-a230-2d41a036a065@redhat.com/ [2]
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Tested in QEMU with syzbot's KASAN config, lockdep enabled, and a small
program: one thread switches the transmit and receive compressors
between Deflate and BSD-Compress with PPPIOCSCOMPRESS, another thread
reads SIOCGPPPCSTATS. A second run also closes CCP through
PPPIOCSFLAGS and keeps creating and closing a second unit.
  without this patch: KASAN report within seconds
  with this patch:    no KASAN or lockdep report in 300 s
                      (196,000 compressor changes, 1.9 million stats
                      reads, 24,000 CCP closes, 1,500 units closed)

The mutex is global, like ppp_mutex, under which PPPIOCSCOMPRESS
already runs. Only SIOCGPPPCSTATS and compressor setup and teardown
take it.

AI tools assisted with the analysis, the code and the changelog.

 drivers/net/ppp/ppp_generic.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index 29847dc4bb45..85115d9d3968 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -304,6 +304,8 @@ static const struct class ppp_class = {
 	.name = "ppp",
 };
 
+static DEFINE_MUTEX(ppp_comp_mutex);
+
 /* per net-namespace data */
 static inline struct ppp_net *ppp_pernet(struct net *net)
 {
@@ -1509,10 +1511,12 @@ ppp_net_siocdevprivate(struct net_device *dev, struct ifreq *ifr,
 
 	case SIOCGPPPCSTATS:
 		memset(&cstats, 0, sizeof(cstats));
+		mutex_lock(&ppp_comp_mutex);
 		if (ppp->xc_state)
 			ppp->xcomp->comp_stat(ppp->xc_state, &cstats.c);
 		if (ppp->rc_state)
 			ppp->rcomp->decomp_stat(ppp->rc_state, &cstats.d);
+		mutex_unlock(&ppp_comp_mutex);
 		if (copy_to_user(addr, &cstats, sizeof(cstats)))
 			break;
 		err = 0;
@@ -3162,6 +3166,7 @@ ppp_set_compress(struct ppp *ppp, struct ppp_option_data *data)
 	if (data->transmit) {
 		state = cp->comp_alloc(ccp_option, data->length);
 		if (state) {
+			mutex_lock(&ppp_comp_mutex);
 			ppp_xmit_lock(ppp);
 			ppp->xstate &= ~SC_COMP_RUN;
 			ocomp = ppp->xcomp;
@@ -3173,6 +3178,7 @@ ppp_set_compress(struct ppp *ppp, struct ppp_option_data *data)
 				ocomp->comp_free(ostate);
 				module_put(ocomp->owner);
 			}
+			mutex_unlock(&ppp_comp_mutex);
 			err = 0;
 		} else
 			module_put(cp->owner);
@@ -3180,6 +3186,7 @@ ppp_set_compress(struct ppp *ppp, struct ppp_option_data *data)
 	} else {
 		state = cp->decomp_alloc(ccp_option, data->length);
 		if (state) {
+			mutex_lock(&ppp_comp_mutex);
 			ppp_recv_lock(ppp);
 			ppp->rstate &= ~SC_DECOMP_RUN;
 			ocomp = ppp->rcomp;
@@ -3191,6 +3198,7 @@ ppp_set_compress(struct ppp *ppp, struct ppp_option_data *data)
 				ocomp->decomp_free(ostate);
 				module_put(ocomp->owner);
 			}
+			mutex_unlock(&ppp_comp_mutex);
 			err = 0;
 		} else
 			module_put(cp->owner);
@@ -3298,6 +3306,7 @@ ppp_ccp_closed(struct ppp *ppp)
 	void *xstate, *rstate;
 	struct compressor *xcomp, *rcomp;
 
+	mutex_lock(&ppp_comp_mutex);
 	ppp_lock(ppp);
 	ppp->flags &= ~(SC_CCP_OPEN | SC_CCP_UP);
 	ppp->xstate = 0;
@@ -3318,6 +3327,7 @@ ppp_ccp_closed(struct ppp *ppp)
 		rcomp->decomp_free(rstate);
 		module_put(rcomp->owner);
 	}
+	mutex_unlock(&ppp_comp_mutex);
 }
 
 /* List of compressors. */
-- 
2.53.0

