Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498363;
	b=AUxD5MkVW5O+Wv1yu0LASE+CQ71WMsyEVAfUzX6qP4QWzXn9aygndwf+Wq5sknjfyQAb
	 nS6GBoOhZdB18Cy3FniR6Jt99lFNjwKeY3n7mNVpTIganfiKTP+p5hg6ff+z9fwzasIUb
	 ICcp+wH6bume2u2EQVTjm+6XshUhoIr9eXFE1tzlREXVGmrd5aNiCum+kwHxNvASc97/7
	 OM17AHjZSdweIJJn6ozwulB7i48kYRLBkb+ZmHXz5SVIaANvuIKKus7J8Bst2w/Pd/jQ9
	 89mHV0arWPJlkHcHScxnjaBweB0k1CAgdtEtG1mAv4rqbmRnT4IU5302vowxr8JhmzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kitt4xDHGpSt0ZMCz+DBLVLvQGswxVBQttSOjbwrqso=;
	b=QnAw1yzFrJYkv4wmGdrcdnrXFDGwkZyBc9kh7QQu9RKJLTXMm9I3XiTnpla7Brrb7tPt
	 9HCW2jWxXtVHUA4BPhS9SiCHoaLcYMTXb0G2f6DQJNa3xJRYKIU0dlhtsIkigs/Zs9wWT
	 JREJd95yROzTSW2cNAOXZwCSHQf5gJUkQt6R13OHqh2obqGV0PteUMlVp3J4iyoygyWRe
	 d4weljxPRzjNBr95ox7osCM/p5/yTLWLcwZCMi9TjlRgk467QRbd1fC8S2t08dMIGdi87
	 zoeFz/3yqNIFRZn6LXvGUc2UVPkE6mZ7r/dp1Gn9DqEX6a8Eoms66UEPmisNH3W3pjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zfChMY6/";
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F234F606A329
	for <linux-ppp@vger.kernel.org>; Thu, 17 Dec 2026 09:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F234F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfChMY6/
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso120425eec.1
        for <linux-ppp@vger.kernel.org>; Thu, 17 Dec 2026 01:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498362; x=1798103162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kitt4xDHGpSt0ZMCz+DBLVLvQGswxVBQttSOjbwrqso=;
        b=zfChMY6/cvaab7kIr/auYmtEvddQSzeReExHgUIGP5FiG47QwR005H/oCJSofDKW6e
         vU+Nki646PqLq3nlGoz9rB3m753fhx5VO0uZz3ge33gYcEE9thXa8jQEiMbcHnmmViwi
         eKviH0FQRh2kpE2TjdKXm+vkbOJ+T7Wbq2XUE+Y0j5FVmlQANGbXcnRUyi3G4HGxVkMm
         47aL36UtOjhll3sIK8iT3VFv6U7oF4JrXo3I55i7yOa/FqOkDVgDLvDFtBB8BKKFFf/f
         ZXbGt/RdtoJDdh+RTH9nYVtO//xh3TGpJmXSAPTZIVfO8Re5Dd3jS+P2qOZRboqDurIz
         RyBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498362; x=1798103162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kitt4xDHGpSt0ZMCz+DBLVLvQGswxVBQttSOjbwrqso=;
        b=hqee60Kn322DQNc3+vUXxAXJLtIiHCIVPSoGBGREMNFq+4vzub8cV9ULF38DSgXAly
         4Dx1MCDXUpBiQpiDo1i4cnic7RZ7inkZ46XGkDu0nOhX/IHb9tR+NPFZi3cSYTBkr73s
         rDCI9JdFlNdqsgVD+efLnL4Sjph/Hs0OxKiwMQaMUToM4MnQk+5KJ6Of9X85E9AVzA40
         BAZj8YNBu0lk7VhpYaAARCyegh2AghjWy+Uwq28BRoYKvnR6HMgKiX33Sl0gvXe9YqMv
         g6JBK88aAbyVStJ2gr8cd7/loZh4pCoukSjoRxvmm8HatEIvj6qWR+VCI61/mMbCyjex
         1m+Q==
X-Forwarded-Encrypted: i=1; AL+hErGpmrUx+o+ak43Wy2H1Q+Ablldb5B2fVn02jd90JWRVTfQ0nbjU1bCrEYoj2rFS7QVLmU9ak7oNzwU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGW9E24bT+dCKAQAASxZMMsupmR6fXkkEXWTIE2cBXNyoscB+Sf
	MhCcBwoGM0cl16O00nm+ZGuG4v36aDNWOgmHrpYqClQs7bXVoS+e5bG73TK0bVgU
X-Gm-Gg: AZFdTZfXXw9tpBWkNgVCNCV5BDzIrS1ncoxz1Zm0ZuWqyKhy49uVDPgUZic3fIIufHi
	RuBZSQd0M+lJQjRBhVyZ1WjGaDU4lNKtoFIBOIbH/VlIw0hwqFheIjwy74HoJr5aO1Us+Jh9MwR
	pjtVxHsF25z7JT9oaXamr8exywMBs4c7AHt+Bngv6N5kDQqsGWg1UQkAyCAeaGhXl9SQ/UGkre4
	PPoShe2wH0S8xvTxsrBqp27Dyf4Pis+60fBfobzLg5SyvLNOSIvZvGbueUN8tG7/4ZQOzI5KcNB
	JH4a950vPRYRuDpDOD3jsQlW6rcl5LI66uwcRoEyWnGhOaVAFDyKyefYrAXrwKB66xBX1+5p5iw
	DCp0vysc9pxKsDNA8ou9bCY4iDlaNwlrdWZp+AtFD7AOYhA1KKBXpqMshhQv+qw1sFJYny7r22p
	SZewqqq2E7K04uXjwFd8WIHWXtTXGB4RTCmm9faDbI4lCxqf9DqrRgyEZQJD9I/ZwbPY63MOTH7
	5m4OSd87spg2zQEs7LuA8Zc37imvAwjkymCWThn4KHqyxTJsb/oflP4RLSMJHQtHhdvhtkUvj2+
	wuEdAKfNyh5yDXFmPcpqHHzmkB2sd9p8Xv/hqTXKlOyhQ0umilMtrcCoqQDoQA+jnx/E37Gc/zi
	Nlg==
X-Received: by 2002:a05:7300:80d0:b0:386:964d:45d2 with SMTP id 5a478bee46e88-38a725a4b6amr1564564eec.11.1797498361773;
        Thu, 17 Dec 2026 01:06:01 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm6399718eec.23.2026.12.17.01.05.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:06:01 -0800 (PST)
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
Subject: [PATCH net 2/2] ppp: free the old VJ state after an RCU grace period
Date: Thu, 17 Dec 2026 09:05:29 +0000
Message-ID: <20261217090528.3993062-4-zhangjiayi1014@gmail.com>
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

SIOCGPPPSTATS reads the VJ compression counters from ppp->vj with only
RTNL held. PPPIOCSMAXCID does not take RTNL. It can replace ppp->vj and
free the old state at the same time, so the stats ioctl reads freed
memory:

  BUG: KASAN: slab-use-after-free in ppp_net_siocdevprivate+0x785/0x870
  Read of size 4 at addr ff110000479c5f24 by task racetest/4999
  Call Trace:
   ppp_get_stats drivers/net/ppp/ppp_generic.c:3429 [inline]
   ppp_net_siocdevprivate+0x785/0x870 drivers/net/ppp/ppp_generic.c:1504
   dev_siocdevprivate net/core/dev_ioctl.c:505 [inline]
   dev_ifsioc+0xb6b/0x1330 net/core/dev_ioctl.c:619
   dev_ioctl+0x84c/0x1150 net/core/dev_ioctl.c:837
   sock_ioctl+0x75f/0x7f0 net/socket.c:1374
  Allocated by task 4998:
   slhc_init+0x76/0x700 drivers/net/slip/slhc.c:101
   ppp_ioctl+0x1552/0x1c00 drivers/net/ppp/ppp_generic.c:895
  Freed by task 4998:
   kfree+0x1c7/0x650 mm/slub.c:6930
   ppp_ioctl+0x1857/0x1c00 drivers/net/ppp/ppp_generic.c:902

The receive error path has the same problem. ppp_input() calls
ppp_receive_error() under rcu_read_lock_bh() only, and slhc_toss()
then writes to the state that PPPIOCSMAXCID may be freeing.

Norbert Szetei reported this race in June, together with the one fixed
in the previous patch [1]. Paolo Abeni suggested RCU instead of taking
the transmit and receive locks in the stats path [2].

Use RCU. PPPIOCSMAXCID still swaps the pointer under ppp_lock(), so
the transmit and receive paths see no change. The old state is freed
after an RCU grace period, once ppp_mutex has been released. The grace
period also covers the receive error path. The stats ioctl reads the
pointer under rcu_read_lock().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Norbert Szetei <norbert@doyensec.com>
Link: https://lore.kernel.org/all/CF6F0CC7-C448-406B-8E24-2025AD585D18@doyensec.com/ [1]
Link: https://lore.kernel.org/all/f81d25c6-4b14-4e48-a230-2d41a036a065@redhat.com/ [2]
Suggested-by: Paolo Abeni <pabeni@redhat.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Tested in the same way as patch 1, with PPPIOCSMAXCID in one thread
and SIOCGPPPSTATS in another.
  without this patch: KASAN report within seconds
  with this patch:    no KASAN or lockdep report in 300 s
                      (1.4 million VJ state changes, 5.7 million
                      stats reads)

ppp->vj is not converted to an __rcu pointer, and its other users are
left as they are. The transmit and receive paths use it under the
locks that PPPIOCSMAXCID holds for the swap. ppp_receive_error() runs
under rcu_read_lock_bh(), which the grace period covers.
ppp_release_interface() frees it when the unit has no users left. A
full __rcu conversion would touch all of these users, so it is left
out of this fix.

AI tools assisted with the analysis, the code and the changelog.

 drivers/net/ppp/ppp_generic.c | 41 ++++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index 85115d9d3968..2b0ea26f1b04 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -721,7 +721,7 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 	struct ppp_idle64 idle64;
 	struct npioctl npi;
 	int unit, cflags;
-	struct slcompress *vj;
+	struct slcompress *vj, *old_vj = NULL;
 	void __user *argp = (void __user *)arg;
 	int __user *p = argp;
 
@@ -900,9 +900,12 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 			break;
 		}
 		ppp_lock(ppp);
-		if (ppp->vj)
-			slhc_free(ppp->vj);
-		ppp->vj = vj;
+		old_vj = ppp->vj;
+		/* Ensure slhc_init() stores are visible before
+		 * publishing ppp->vj to RCU readers.
+		 */
+		smp_wmb();
+		WRITE_ONCE(ppp->vj, vj);
 		ppp_unlock(ppp);
 		err = 0;
 		break;
@@ -970,6 +973,10 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 
 out:
 	mutex_unlock(&ppp_mutex);
+	if (old_vj) {
+		synchronize_rcu();
+		slhc_free(old_vj);
+	}
 
 	return err;
 }
@@ -3414,7 +3421,7 @@ static void
 ppp_get_stats(struct ppp *ppp, struct ppp_stats *st)
 {
 	struct net_device *dev = netdev_from_priv(ppp);
-	struct slcompress *vj = ppp->vj;
+	struct slcompress *vj;
 	int cpu;
 
 	memset(st, 0, sizeof(*st));
@@ -3434,16 +3441,20 @@ ppp_get_stats(struct ppp *ppp, struct ppp_stats *st)
 	}
 	st->p.ppp_ierrors = DEV_STATS_READ(dev, rx_errors);
 	st->p.ppp_oerrors = DEV_STATS_READ(dev, tx_errors);
-	if (!vj)
-		return;
-	st->vj.vjs_packets = vj->sls_o_compressed + vj->sls_o_uncompressed;
-	st->vj.vjs_compressed = vj->sls_o_compressed;
-	st->vj.vjs_searches = vj->sls_o_searches;
-	st->vj.vjs_misses = vj->sls_o_misses;
-	st->vj.vjs_errorin = vj->sls_i_error;
-	st->vj.vjs_tossed = vj->sls_i_tossed;
-	st->vj.vjs_uncompressedin = vj->sls_i_uncompressed;
-	st->vj.vjs_compressedin = vj->sls_i_compressed;
+	rcu_read_lock();
+	vj = READ_ONCE(ppp->vj);
+	if (vj) {
+		st->vj.vjs_packets = vj->sls_o_compressed +
+				     vj->sls_o_uncompressed;
+		st->vj.vjs_compressed = vj->sls_o_compressed;
+		st->vj.vjs_searches = vj->sls_o_searches;
+		st->vj.vjs_misses = vj->sls_o_misses;
+		st->vj.vjs_errorin = vj->sls_i_error;
+		st->vj.vjs_tossed = vj->sls_i_tossed;
+		st->vj.vjs_uncompressedin = vj->sls_i_uncompressed;
+		st->vj.vjs_compressedin = vj->sls_i_compressed;
+	}
+	rcu_read_unlock();
 }
 
 /*
-- 
2.53.0

