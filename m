Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615620;
	b=OLu58Fdq7JtE89QKse5paYnf9lpr+xMNy9okcSJhOcWltXIXCUjxv6FutmwOmQP5NCFs
	 vRddUUqyVmE+e+o14IkOD/vilNe8ha3jxK7Rci/zSe9p9iwK/0/qod7iHfG7aKlbgQ+dz
	 NUNFuBZ9+mgRhvNlSQwPMpnKLuysQPVfeLV5MgsRsUzfW233wztC6efLGVgFD+Tzjm8lD
	 mI29Wf6ysjEcX/5CY5UUlcZZiB5Andg6sb6Zq1eHLRDu9CU0pi/KDkexgBnyVJNRWx113
	 paDRel9IrbbTm6HXRrpHunr3635hZ9jJyTbaADJX2W6ZjlZ2IYt1U4/ERK0NYjfFHKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615620;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0M0AmKE2NG3sOE5aIj+EqMFi5Vsg046JZdIBHdFVo0U=;
	b=utom4YDZDDxSiqXIjypBb/3CeHUDlL495e4NvZLa8dBo0BYqGvpP3TY//D/SLFpEwyMC
	 wkT1CYChGNVsHDT0bEpGsiifs3rEYw8b3qSBG9V3WfTFZihi5opgyAVneNFSe1M1vwm9o
	 oc56hLzpeGHj16Rx/wFEpB7j9Oa56eaU+A2xobM1VCM67MfxIfAwEnrQ+06NkYJfWHLFM
	 VtvBV3jo0yuCu3GeyeXnY9HNIi2/7ZPOeCvjYAe58cGxeyj8agPXNdz+EvlRDTwdVg1rg
	 sOW5R/EoHTZhIisUeVwWOaRfYnOrgpo9+NzgCiJVa5uZzgdAH+/8GZdg085DykRh9KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 185EC606A32D;
	Fri, 18 Dec 2026 17:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 185EC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0M0AmKE2NG3sOE5aIj+EqMFi5Vsg046JZdIBHdFVo0U=; b=a89mp/f8zfANO
	WqYQnZcbMFHX7sJ1EK5ZoQY01Vr/RK/0eO1F72cg/pCBmmweZl3FAVrnIKerFT7E
	PXWAMeiBEnSigMGyGw4EQ7BcdDif0DNBLTLdxaU6bbhNpJ0ByrwciYAqyZpX2gd3
	WbkgWwHVGcNCpavPrngPtt/Bfm2c04=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:454:4111:5bf5:c4b8:35b6:128d:1ea7])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBmD6LVbyVrw58MAA--.22696S2;
	Sat, 19 Dec 2026 01:39:34 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+6b18da3ef22e33061add@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn,
	julius@bairaktaris.de
Subject: [PATCH net v3] ppp: serialize channel operations with unregister
Date: Sat, 19 Dec 2026 01:39:31 +0800
Message-Id: <20261218173931.653590-1-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:BrQMCkBmD6LVbyVrw58MAA--.22696S2
X-Coremail-Antispam: 1UD129KBjvJXoW3Jw43Jry8Jw15AryxWryrCrg_yoWfGF1fpF
	y5K3y7tr4ktFZYqay8Gw4UZr47ZrnrWayUGry5KwsYkrW0gr1fKrnIv34j9F15CrZ7CrWU
	tw4Fqas5uF4UJ3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBE14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv6xkF7I0E14v26r4j6r
	4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IE
	rcIFxwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vEIx
	C_GwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v2
	6r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2
	Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_
	Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMI
	IF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0JUzuWdUUUUU
	=
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAgULEWslSWEXqQAAsF

The channel unregister path disconnects a channel before clearing
pch->chan. A concurrent PPPIOCDISCONN can clear pch->ppp before removing
pch->clist and waiting for network readers. Unregister can then see a
disconnected channel and clear pch->chan while readers may still use it.

Serialize PPPIOCCONNECT and PPPIOCDISCONN with unregister using chan_sem.
Hold it in unregister across disconnect and clearing pch->chan, so an
in-flight disconnect completes list removal and synchronize_net() before
the channel driver can release its ppp_channel.

Bridge setup updates both endpoints in stages and can race with unregister.
Serialize bridge and unbridge control operations with the teardown state
transition using ppp_bridge_mutex. This global mutex keeps a bridge setup
from being interrupted between its endpoint updates; it is only used by
bridge, unbridge and teardown control paths, not packet forwarding.

Under all_channels_lock, mark the channel dead under upl and remove it
from the lookup lists as one transition. A PPPIOCATTCHAN lookup therefore
either takes its reference before the dead mark and list removal, or can
no longer find the channel. Bridge setup checks both endpoints under upl
and fails if either is dead. A bridge either completes before teardown and
is removed by unregister, or sees the dead state and fails.

Fixes: 6a196e83a1a7 ("ppp: disconnect channel before nullifying pch->chan")
Reported-by: syzbot+6b18da3ef22e33061add@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=6b18da3ef22e33061add
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
Changes in v3:
- Avoid nested channel mutexes for bridge setup.
- Mark channels dead as they are removed from the lookup lists.
- Drop the redundant chan_sem around PPPIOCUNBRIDGECHAN.
- Explain why bridge control operations share a global mutex.

diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index 1a610a1..51d6b75 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -174,13 +174,13 @@ struct channel {
 	struct ppp_file	file;		/* stuff for read/write/poll */
 	struct list_head list;		/* link in all/new_channels list */
 	struct ppp_channel *chan;	/* public channel data structure */
-	struct mutex chan_sem;		/* protects `chan' during chan ioctl */
+	struct mutex chan_sem;		/* protects chan ioctls; serializes with unregister */
 	spinlock_t	downl;		/* protects `chan', file.xq dequeue */
 	struct ppp __rcu *ppp;		/* ppp unit we're connected to */
 	struct net	*chan_net;	/* the net channel belongs to */
 	netns_tracker	ns_tracker;
 	struct list_head clist;		/* link in list of channels per unit */
-	spinlock_t	upl;		/* protects `ppp' and 'bridge' */
+	spinlock_t	upl;		/* protects ppp, bridge and channel teardown state */
 	struct channel __rcu *bridge;	/* "bridged" ppp channel */
 	struct rcu_head rcu;		/* for RCU-deferred free of the channel */
 #ifdef CONFIG_PPP_MULTILINK
@@ -207,6 +207,8 @@ struct ppp_config {
  */
 
 static DEFINE_MUTEX(ppp_mutex);
+/* Serializes bridge changes with channel dead-state updates. */
+static DEFINE_MUTEX(ppp_bridge_mutex);
 static atomic_t ppp_unit_count = ATOMIC_INIT(0);
 static atomic_t channel_count = ATOMIC_INIT(0);
 
@@ -639,17 +641,33 @@ static struct bpf_prog *compat_ppp_get_filter(struct sock_fprog32 __user *p)
  */
 static int ppp_bridge_channels(struct channel *pch, struct channel *pchb)
 {
+	struct channel *bridge;
+	int ret = -EALREADY;
+
+	if (pch == pchb)
+		return ret;
+
+	mutex_lock(&ppp_bridge_mutex);
 	spin_lock(&pch->upl);
+	if (pch->file.dead) {
+		ret = -ENODEV;
+		goto err_pch;
+	}
 	if (rcu_dereference_protected(pch->ppp, lockdep_is_held(&pch->upl)) ||
 	    rcu_dereference_protected(pch->bridge, lockdep_is_held(&pch->upl))) {
 		spin_unlock(&pch->upl);
-		return -EALREADY;
+		goto out_unlock;
 	}
 	refcount_inc(&pchb->file.refcnt);
 	rcu_assign_pointer(pch->bridge, pchb);
 	spin_unlock(&pch->upl);
 
 	spin_lock(&pchb->upl);
+	if (pchb->file.dead) {
+		ret = -ENODEV;
+		spin_unlock(&pchb->upl);
+		goto err_unset;
+	}
 	if (rcu_dereference_protected(pchb->ppp, lockdep_is_held(&pchb->upl)) ||
 	    rcu_dereference_protected(pchb->bridge, lockdep_is_held(&pchb->upl))) {
 		spin_unlock(&pchb->upl);
@@ -659,45 +677,51 @@ static int ppp_bridge_channels(struct channel *pch, struct channel *pchb)
 	rcu_assign_pointer(pchb->bridge, pch);
 	spin_unlock(&pchb->upl);
 
-	return 0;
+	ret = 0;
+	goto out_unlock;
 
 err_unset:
 	spin_lock(&pch->upl);
-	/* Re-read pch->bridge with upl held in case it was modified concurrently */
-	pchb = rcu_dereference_protected(pch->bridge, lockdep_is_held(&pch->upl));
+	bridge = rcu_dereference_protected(pch->bridge, lockdep_is_held(&pch->upl));
 	RCU_INIT_POINTER(pch->bridge, NULL);
 	spin_unlock(&pch->upl);
+	mutex_unlock(&ppp_bridge_mutex);
 	synchronize_rcu();
 
-	if (pchb)
-		ppp_release_channel(pchb);
+	if (bridge)
+		ppp_release_channel(bridge);
+
+	return ret;
 
-	return -EALREADY;
+err_pch:
+	spin_unlock(&pch->upl);
+out_unlock:
+	mutex_unlock(&ppp_bridge_mutex);
+	return ret;
 }
 
 static int ppp_unbridge_channels(struct channel *pch)
 {
 	struct channel *pchb, *pchbb;
 
+	mutex_lock(&ppp_bridge_mutex);
 	spin_lock(&pch->upl);
 	pchb = rcu_dereference_protected(pch->bridge, lockdep_is_held(&pch->upl));
 	if (!pchb) {
 		spin_unlock(&pch->upl);
+		mutex_unlock(&ppp_bridge_mutex);
 		return -EINVAL;
 	}
 	RCU_INIT_POINTER(pch->bridge, NULL);
 	spin_unlock(&pch->upl);
 
-	/* Only modify pchb if phcb->bridge points back to pch.
-	 * If not, it implies that there has been a race unbridging (and possibly
-	 * even rebridging) pchb.  We should leave pchb alone to avoid either a
-	 * refcount underflow, or breaking another established bridge instance.
-	 */
+	/* Only modify pchb if pchb->bridge points back to pch. */
 	spin_lock(&pchb->upl);
 	pchbb = rcu_dereference_protected(pchb->bridge, lockdep_is_held(&pchb->upl));
 	if (pchbb == pch)
 		RCU_INIT_POINTER(pchb->bridge, NULL);
 	spin_unlock(&pchb->upl);
+	mutex_unlock(&ppp_bridge_mutex);
 
 	synchronize_rcu();
 
@@ -754,11 +778,15 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 		case PPPIOCCONNECT:
 			if (get_user(unit, p))
 				break;
+			mutex_lock(&pch->chan_sem);
 			err = ppp_connect_channel(pch, unit);
+			mutex_unlock(&pch->chan_sem);
 			break;
 
 		case PPPIOCDISCONN:
+			mutex_lock(&pch->chan_sem);
 			err = ppp_disconnect_channel(pch);
+			mutex_unlock(&pch->chan_sem);
 			break;
 
 		case PPPIOCBRIDGECHAN:
@@ -3000,27 +3028,30 @@ ppp_unregister_channel(struct ppp_channel *chan)
 		return;		/* should never happen */
 
 	chan->ppp = NULL;
-
+	pn = ppp_pernet(pch->chan_net);
+	mutex_lock(&pch->chan_sem);
+	mutex_lock(&ppp_bridge_mutex);
+	spin_lock_bh(&pn->all_channels_lock);
+	spin_lock(&pch->upl);
+	pch->file.dead = 1;
+	list_del(&pch->list);
+	spin_unlock(&pch->upl);
+	spin_unlock_bh(&pn->all_channels_lock);
+	mutex_unlock(&ppp_bridge_mutex);
 	/*
-	 * This ensures that we have returned from any calls into
-	 * the channel's start_xmit or ioctl routine before we proceed.
+	 * Wait for channel ioctls before disconnecting. This also makes
+	 * unregister wait for a concurrent PPPIOCDISCONN to finish unlinking
+	 * the channel and its synchronize_net().
 	 */
 	ppp_disconnect_channel(pch);
-	mutex_lock(&pch->chan_sem);
 	spin_lock_bh(&pch->downl);
 	pch->chan = NULL;
 	spin_unlock_bh(&pch->downl);
-	mutex_unlock(&pch->chan_sem);
-
-	pn = ppp_pernet(pch->chan_net);
-	spin_lock_bh(&pn->all_channels_lock);
-	list_del(&pch->list);
-	spin_unlock_bh(&pn->all_channels_lock);
 
 	ppp_unbridge_channels(pch);
 
-	pch->file.dead = 1;
 	wake_up_interruptible(&pch->file.rwait);
+	mutex_unlock(&pch->chan_sem);
 
 	ppp_release_channel(pch);
 }
@@ -3511,6 +3542,9 @@ ppp_connect_channel(struct channel *pch, int unit)
 		goto out;
 	dev = netdev_from_priv(ppp);
 	spin_lock(&pch->upl);
+	ret = -ENOTCONN;
+	if (pch->file.dead)
+		goto outl;
 	ret = -EINVAL;
 	if (rcu_dereference_protected(pch->ppp, lockdep_is_held(&pch->upl)) ||
 	    rcu_dereference_protected(pch->bridge, lockdep_is_held(&pch->upl)))
-- 
2.34.1

