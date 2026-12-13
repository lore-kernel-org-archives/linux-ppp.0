Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797122555;
	b=2i4+FMKIgYsARwiqNOqDXxW786rl0GXvHSQfH9qGtBtVn3I7SeLPwxLO7HzZvHIIzv/d
	 RlgYLHJMgb02UI8or43oGqJvU5Y0rUacnRq/Zn3TYWZbDs7hMEwpRygspnJR+XHb8Dx6p
	 DJi4o0w7DLMHgLpHazPEhPUkkSxggEQueljqnAlGWBtYKUNI4hULHXr1/qNqz7I9GUOcw
	 zYFyED8zuDF0QHsVpYmwvJ9iR+c3YtMgPD8CU33PI7iKvq2Mo430IYngCPWsGd/0fNVSb
	 2EmEHAPQFmUiUwnFdcs45nncXqR9J2lDOoc05Qw6KgEy+4paAsj2XQed1v0fF65g2jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122555;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n8aeOE0kyOhuR1rTvaHQOSlkHNfKs06f4ORty3XguPQ=;
	b=U9YHWpLCa3z14e8iEE9IsTSm5VGsD3EROpufRZVpUdFksqo9BJQY9ZDVMfd2CO6FHNM/
	 MukxAY20eSJmvA6Ywxhnbn9H3pQ0a/6VHjcD/pQvOOXThYZNKyCd6K4hPfwS9HUHBkha8
	 VhUt9g5KYIIn0QLylcabzgFNjrrw9lpDekVIMerAz7NypXvKrGzct8LyV4rSYwNjLj16K
	 MQTVfaUnGNrM8kjS2rNfh6mDQMOge7xwixkIEp64c9yCkQ+qWZXnImMjupop7+1RJnxEF
	 fziCz1GNmajBxl0a8C5n5U4oJesiq7haKIUD1F0PAhj30V4O6bb58+y4Lu+nq+jpz2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drWMtr4N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD98606A31A;
	Sun, 13 Dec 2026 00:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drWMtr4N
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797122555;
	b=hmdEVrI2gKORLixNd66y/MBmBp0AScsrg7AdWdJyu3GEIs0qGGMA4m7ROy8jdQ7yQ8Wo
	 iCqD89IbmBHsIYq++mQbzt5dO1m9r/1jmADy4He9pZsO/IqqrJFoVUFgF1CvVDI7CmJC0
	 7zckCTKhhfjpC2vOuK00jdgSHtL3Ic+/YOJYQitxPaImit/prHgrHYJGMoHf4T5OyYRse
	 nceoobs4FeRc77OTLFOEQo+TAUQJhngqZl/ueOZizF4LV7RI3zmEoT4IGIr63/KT4YABD
	 m0submpimnei4SRwQeRH67LGuSZbkSLQimHrrkM9mp9XVrTuBxjn2+jW6tH+awK/EkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797122555;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=n8aeOE0kyOhuR1rTvaHQOSlkHNfKs06f4ORty3XguPQ=;
	b=BPPrZ98gODt2Vxkc+NOrO2UnfMC9jpbv0sOD6+bMmytviq+RrHEWE0wLQ4hW5HUSVDj/
	 79s9kHS2xbrOQnxfaDaqmmayVraP+Z1ROEUCGnfRCREhAhz6ktp4TOOPUbaNG1PqsMb7c
	 Q5sKVRWFdKfgA9P8IOO/L69lLnkoFNCcKPDVGIgjDa7j6f3L04icL4d4flMingn9Iz90n
	 15ZnIH8576/tAM/G9PcdqAzeXwqwqbNL5KntppfIYAsBut9cC0S8gcyi2ZiEKZui4BVtN
	 IAcyv2sOCl261HQsYAuJCh54COr4maN7SuHJogB4UpOSQ0dYm0SaTs57QjrsILhGhTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 99CFF1F01562;
	Sun, 13 Dec 2026 00:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797122555;
	bh=n8aeOE0kyOhuR1rTvaHQOSlkHNfKs06f4ORty3XguPQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=drWMtr4NUPwml1sFxVQ+2+4NioVSW1rie7jcCy/f53TLVOpiisXPTLrDUT5btUa3f
	 c3OEMpNTshzr6ajVf1siKqvJW7KsbIWt1a5tYPiSj0X8W6MyyYr0FX1h2WIGlHcM3l
	 RkqQ//LLNq/VueakCafTsmm59U14PAyh5n1D6siQMjl64vUUwme48jVS5utcr/2mQ/
	 Bx4nnwemjxa0oOQ+wqVuDZulLocBbG1IUdN8lkwkosFhtv+8HvA31/vKyB/Sw0kREK
	 Ul/3VugNFECnsRdjmhe6QwhUwFs934X15Kix8hXswEg7c86YUcEnJeEH2Z/1qWmKaG
	 W53tLKCfnRfQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EC7A753136;
	Sun, 13 Dec 2026 00:42:33 +0000 (UTC)
From: Slava Birin via B4 Relay <devnull+slavabirin1.yandex.ru@kernel.org>
Date: Sun, 13 Dec 2026 01:42:33 +0100
Subject: [PATCH net] ppp: prevent reconnecting channel during unregister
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
Message-Id: <20261213-ppp-fix-unregister-connect-race-v1-1-448e1738143b@yandex.ru>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNSw7CMAxEr1J5jaUkIH5XQSySMBSzcCMnRUhV7
 06A5RvNvFmowgSVzsNChpdUmbSD3wyUH1FHsNw6U3Bh74PfcimF7/LmWQ2j1AbjPKkiN7aYwS7
 FncMxp8MpULcUQ6//Hi6kaHT9h3VOzz76umldP4L/+RaIAAAA
X-Change-ID: 20261213-ppp-fix-unregister-connect-race-0ba40e8cb792
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: linux-ppp@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Qingfang Deng <dqfext@gmail.com>, 
 syzbot+3b775de8f788645b9a61@syzkaller.appspotmail.com, 
 Slava Birin <slavabirin1@yandex.ru>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797122553; l=3279;
 i=slavabirin1@yandex.ru; s=20261208; h=from:subject:message-id;
 bh=vS1BgNmUWitliTf80+cdwbVBzRlHV5t24qwPtyc+T4A=;
 b=P3x3sERhKqGNVy8O0iYK3CKdagQNfIXycKGiH5zDRWaWqcyvdAsRGZL4JYDtxWQXh1IGbcur1
 /3URLpK6ZsCCsBh8PRuPTZ40so4XTTr0Ji9RwptqBHDzhC3hvwbAWGg
X-Developer-Key: i=slavabirin1@yandex.ru; a=ed25519;
 pk=lCMJTKIqpFN0JekBqI0LyzjdOZEYZxVJ4VIx403ESMA=
X-Endpoint-Received: by B4 Relay for slavabirin1@yandex.ru/20261208 with
 auth_id=1794
X-Original-From: Slava Birin <slavabirin1@yandex.ru>
Reply-To: slavabirin1@yandex.ru
Content-Transfer-Encoding: 7bit

From: Slava Birin <slavabirin1@yandex.ru>

After commit 6a196e83a1a7 ("ppp: disconnect channel before nullifying
pch->chan"), ppp_unregister_channel() calls ppp_disconnect_channel()
before clearing pch->chan. Between those steps, a concurrent
PPPIOCCONNECT can still re-attach pch to a ppp unit because pch->file.dead
is not set yet and pch->chan is still non-NULL. Clearing pch->chan then
causes a NULL pointer dereference in ppp_push(). Similarly, dropping
pch->upl before list_del_rcu() in ppp_disconnect_channel() allows a
concurrent disconnect to race with unregister before synchronize_net()
completes.

Mark pch->file.dead under pch->upl at the start of
ppp_unregister_channel() and reject dead channels in ppp_connect_channel()
with -ENOTCONN. Keep pch->upl held across ppp_lock(ppp) and
list_del_rcu() in ppp_disconnect_channel(), and ensure synchronize_net()
runs in ppp_unregister_channel() before clearing pch->chan.

Reported-by: syzbot+3b775de8f788645b9a61@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3b775de8f788645b9a61
Fixes: 6a196e83a1a7 ("ppp: disconnect channel before nullifying pch->chan")
Signed-off-by: Slava Birin <slavabirin1@yandex.ru>
---
 drivers/net/ppp/ppp_generic.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index 29847dc4b..d722f0442 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -3092,11 +3092,16 @@ ppp_unregister_channel(struct ppp_channel *chan)
 
 	chan->ppp = NULL;
 
+	spin_lock(&pch->upl);
+	pch->file.dead = 1;
+	spin_unlock(&pch->upl);
+
 	/*
 	 * This ensures that we have returned from any calls into
 	 * the channel's start_xmit or ioctl routine before we proceed.
 	 */
-	ppp_disconnect_channel(pch);
+	if (ppp_disconnect_channel(pch))
+		synchronize_net();
 	mutex_lock(&pch->chan_sem);
 	spin_lock_bh(&pch->downl);
 	pch->chan = NULL;
@@ -3110,7 +3115,6 @@ ppp_unregister_channel(struct ppp_channel *chan)
 
 	ppp_unbridge_channels(pch);
 
-	pch->file.dead = 1;
 	wake_up_interruptible(&pch->file.rwait);
 
 	ppp_release_channel(pch);
@@ -3603,6 +3607,9 @@ ppp_connect_channel(struct channel *pch, int unit)
 		goto out;
 	dev = netdev_from_priv(ppp);
 	spin_lock(&pch->upl);
+	ret = -ENOTCONN;
+	if (pch->file.dead)
+		goto outl;
 	ret = -EINVAL;
 	if (rcu_dereference_protected(pch->ppp, lockdep_is_held(&pch->upl)) ||
 	    rcu_dereference_protected(pch->bridge, lockdep_is_held(&pch->upl)))
@@ -3652,7 +3659,6 @@ ppp_disconnect_channel(struct channel *pch)
 
 	spin_lock(&pch->upl);
 	ppp = rcu_replace_pointer(pch->ppp, NULL, lockdep_is_held(&pch->upl));
-	spin_unlock(&pch->upl);
 	if (ppp) {
 		/* remove it from the ppp unit's list */
 		ppp_lock(ppp);
@@ -3660,6 +3666,9 @@ ppp_disconnect_channel(struct channel *pch)
 		if (--ppp->n_channels == 0)
 			wake_up_interruptible(&ppp->file.rwait);
 		ppp_unlock(ppp);
+	}
+	spin_unlock(&pch->upl);
+	if (ppp) {
 		synchronize_net();
 		ppp_release_interface(ppp);
 		err = 0;

---
base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
change-id: 20261213-ppp-fix-unregister-connect-race-0ba40e8cb792

Best regards,
--  
Slava Birin <slavabirin1@yandex.ru>


