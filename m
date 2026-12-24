Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127411;
	b=CC6M0AuCfyIgKIOvSxrFJ/uDEQh3LFZ44Dx+9lPtFD/DbEIS5jfT1kE1xZo0PI398v4j
	 BD2Ao+ExjUXHsJYq/lkTvPVj+rtEIlC05No4PyPr4hAJvp4zNPkfcFJX9SVm52ZzKwAEG
	 I6pNiLvpL+UTuw/2H9hFUnQuwffeU1Rg5vHnK0/5IMU4/A0XYaKSlDV2KmbHIKH0ctmVm
	 CqkTJm5BCxU/FQO5bsCYsOu1OlFBLa4QdU1zqDjsCFroDyv3gsfnq6DCSp5F7nur9zMSr
	 xzg8kRAGQtwVA/nyskKPoyBnYxgHuwWlmuWVfTxAHUrmJUSHvKSkqUyxtN5hHPzf8XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TbShzEPPrnVTybyIRUsq1rbhy4jts9EOT9/hPPWqemE=;
	b=vZMKDXqEpJ68csFOdWqNwdeQFY927gW2Z/5BTElMZpqzb2CtxuCmBH3TMIUL5nyhD7iM
	 IpIryt4DwEkQMTPwp+Le3bYDBOg09mn6rD3l6AVk+9bzbziYfJ6HcPlOvpA0eYlQHSyAS
	 g2lGvE9/lWAUF0dr5Le3o0eO3cLVqHPm6hQILhYJMwPbKlAMKkFRsgkYUY9FATJ0Zm2M3
	 5TiAV/jm0aTY+FTuMmDZsIQx9s/97aukQcUF8w8VtwZ9DFhmeEgIl3u0rGJeDUaDAAAXN
	 lTgeS0I/8qbJjJhPYDzG2A9MqoMhL2TWjBNpc96czpSeCQmFzjxAsS8XriBa69InmzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmsm8WVf;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F96606A321
	for <linux-ppp@vger.kernel.org>; Thu, 24 Dec 2026 15:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F96606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmsm8WVf
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38acbc73b74so2962989eec.0
        for <linux-ppp@vger.kernel.org>; Thu, 24 Dec 2026 07:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798127409; x=1798732209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TbShzEPPrnVTybyIRUsq1rbhy4jts9EOT9/hPPWqemE=;
        b=mmsm8WVfXDhtRoPVemXuORbS9wF3cflGTcbkMKtbCaGmv+WX5I7joUl0BUkUAfhIyC
         +3lve5b75mMff+qmjTPHc6x63tQcbSGtP83kODXA57Gmz8leV6yqqjvNldloQ8EU63DO
         eWDWKcHQvyAMZT2NVXKkccGW59pAQP/cec11PmWtiipJNRbo556gPzR1P8gVs0+UZG60
         X7Z5FcEmCEtOQyEHtAjPKIngi4KyCiPbHQnjJaHhW0J7qwzhhPv0cyw+vzfawb2xoa+j
         35bum6CM55LqazIlRfmiy9BKpGcD5lSBBE4EFedAfpwvb8U0leHu/8xLV3cLvblouJGF
         SMRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798127409; x=1798732209;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TbShzEPPrnVTybyIRUsq1rbhy4jts9EOT9/hPPWqemE=;
        b=iJCMawjyALhM+YnW4UqhTbzg2WoiASUdVYPUKDX9/WLJ4KrNdBLYgl8GvaNq8NlWVv
         Nb1Rie0IsomW0dK2w/rz7RNGT82xF/clGDRWrYDMkTzB3BlW7yf6z2mQGDGHE0UMr4bt
         qsX7REKvJ/Fe19DeoVnPuMf+dn8uJOeua4/+8jEwHwaKJrVXBqCrEVcIjJYbJ1Hg6ufR
         HcGneN7szZ8+W98MOAyxX7PSLefCsUeIZD3rCmg3ANfOpjGN9qFvFKT8szXZzFwN11jS
         LG4Ij5zV+zd7t8lM6r7OnzXT6pqBF2I596h+1xRkjFArw1nneQ1G2LebL8OpeZk7dF0f
         uPqA==
X-Forwarded-Encrypted: i=1; AL+hErH9q31C3bu4BHOThp7LCjEO+dWJYRfc+msVjaJtDSwHo6xUF6opNWECb7obpZJJsVxveo7U2HJPv3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFm/G8GLH5x8CjoEssN5UJoo1JOkHcBalS4scFAAvsf595+5AwC
	GNzHXyLOkDvOE/utk75GzEhE2h/gCB9aUP0IUtB6mdFtaEqRjR1yjOkt
X-Gm-Gg: AZFdTZfLoZlEvaGjLdd2DDtsfjLywOLO9dzgCZxmsLoVOvLdq0qhBxCHswtBOu5CypZ
	2IK3a3AZ4/Uhchmd2QAk5CA6HqJFxp/NZ6m/mpQeY1ZXHJk3Vhsm90Mu6EiXm+jYKnPBtpi9w9W
	m0e54WKEu+9ALVjAmQS+CITSdSI3EM2MHFypFHx4P6IK/VyO6pEMFiPKclvD8eAsmjHm7ke/zz/
	ZEWRPL8hZX9JSD0H4GDeGWSq2ZIj9qxEMdMAD+zvDsILt856vTZfn1/0fzbLoDV75VBZSguuNBg
	GyJjRRRFijSuwsj8NMJDj1SirfFQA5movEeb9Fe/4PWtsknpQkE7uAnnCEFR+DAqUmg1wZ+K01g
	bQT07zZP79LDkfJ63SS86byKOtVDuzqiyerJfxlXofuchZqFClu4mn4bFBoSRGiKSocrqR3xJD/
	FzVMhzoWH+yPSUDd04ysFY15Vc3F0FOAq2mXb76Z+ExTQy3CrTFFUpcT/9gH3D9rYFVYmd3nWDg
	S52GvvPQ3xNyrqm0xpdynGC785U+dJCJxgBPyhsTqT4RRAwihd0FmJas+wKoa2lMdNXuU/C0sqt
	M8KlYT56IwxjEm/pE1q8zRW8BUc+fSZozbeJOLidKlG9wqdM1vvBXYMCXnuhLnSw59XutjVyyQt
	xPuwOE+9uzHxdGGkHgdWi2KIMWuBXGx3oEjPEB9f02okN
X-Received: by 2002:a05:7300:7b8a:b0:386:9e9c:867 with SMTP id 5a478bee46e88-38b2795e64dmr14823980eec.10.1798127408536;
        Thu, 24 Dec 2026 07:50:08 -0800 (PST)
Received: from DESKTOP-TQQQPP3 ([211.226.111.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm990619eec.14.2026.12.24.07.50.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:50:08 -0800 (PST)
From: GeunSoo Son <soovwv@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-ppp@vger.kernel.org,
	Qingfang Deng <qingfang.deng@linux.dev>
Subject: [PATCH net v2] pptp: make the call id table per network namespace
Date: Fri, 25 Dec 2026 00:49:36 +0900
Message-ID: <20261224154936.323616-1-soovwv@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

The PPTP driver keeps one call id table, callid_sock[] with
callid_bitmap, for all network namespaces, and none of its users checks
the namespace:

 - pptp_rcv() looks a socket up by call id and source address only, so a
   GRE packet received in one namespace can reach a PPTP socket of
   another one.
 - bind() fails with -EBUSY when another namespace uses the call id.
 - connect() fails with -EALREADY when another namespace has a session
   with the same peer address and call id.

The transmit path has used the namespace of the socket since commit
08252b32311c ("pptp: lookup route with the proper net namespace"), and
PPPoE, GRE and L2TP already do their lookups per namespace.

A process that has CAP_NET_RAW in its own network namespace and knows
the call id and peer address of a session in another namespace can pass
frames to that session and disrupt it, even when there is no network
path between the two namespaces. Calling bind() and connect() needs no
capability.

Keep the bound sockets in an XArray per namespace. The receive path uses
the namespace of the receiving device; bind(), connect() and release()
use that of the socket. A socket no longer gets GRE packets that arrive
in another namespace. The XArray also finds a free call id when bind()
is given 0, so the array, the bitmap and chan_lock go away.

bind() now allocates XArray nodes and can fail with -ENOMEM.
add_chan() tests for err < 0 because xa_alloc_cyclic() returned 1 after
a wrap before commit 4c97a17a252b ("xarray: make xa_alloc_cyclic()
return 0 on all success cases"). connect() now also sees a session bound
to call id 65535; the old loop stopped one before it.

I led this work and used an AI coding assistant as a tool for research,
code, tests and text. The bug was found with it, by searching the socket
families for missing namespace checks. Test programs confirmed it on
mainline, with no kernel change and no error injection.

With this patch the same programs no longer show the problem on a kernel
with KASAN and lockdep. The kernel selftests have no PPTP test, and I
did not run the other selftests.

Fixes: 00959ade36ac ("PPTP: PPP over IPv4 (Point-to-Point Tunneling Protocol)")
Signed-off-by: GeunSoo Son <soovwv@gmail.com>
---
v2:
 - XArray per namespace instead of a 64K array, as discussed with
   Qingfang Deng; this also removes the 520 KiB allocation that the
   sashiko.dev review of v1 commented on
 - use my real name, as requested by Qingfang Deng
v1: https://lore.kernel.org/netdev/20261223085511.72263-1-soovwv@gmail.com/

Tested on the base commit with KASAN and lockdep: packets no longer
cross between two namespaces, and bind() and connect() no longer fail
because of the other namespace. Filling the automatic call id range, 40
seconds of bind() and close() under GRE traffic, and bind() failures
from failslab gave no warning. sparse gives no warning for pptp.c. On
6.12.122 the patched module passes the namespace and call id tests, and
a session between accel-ppp and pptp-linux passes traffic.

With this patch, KCSAN reports one race in pptp.c in a test that binds,
connects and closes sockets under GRE traffic: the -EALREADY check reads
the peer call id of another socket without its lock while connect() on
that socket sets it. The unpatched driver has this race too, so I left
it out of this fix.

On 6.12.122 (two boots, one with a slightly older version of the patch)
receiving a packet took 4.25-4.96 us instead of 4.32-4.92 us. bind()
took up to 0.2 us longer. The -EALREADY check in connect(), with one
bound socket, took 0.76-1.88 us instead of 0.58-0.76 us.

pptp.c compiles without warnings with clang and for arm64. I did not run
those builds.

A sender that has a route to the session and can spoof the peer address
can still pass frames to it; PPTP has no authentication for that.

A reproducer is available and can be sent privately to the maintainers.

 drivers/net/ppp/pptp.c | 137 +++++++++++++++++++++++++----------------
 1 file changed, 85 insertions(+), 52 deletions(-)

diff --git a/drivers/net/ppp/pptp.c b/drivers/net/ppp/pptp.c
index a797a06..15bb2ae 100644
--- a/drivers/net/ppp/pptp.c
+++ b/drivers/net/ppp/pptp.c
@@ -13,7 +13,6 @@
 #include <linux/netdevice.h>
 #include <linux/net.h>
 #include <linux/skbuff.h>
-#include <linux/vmalloc.h>
 #include <linux/init.h>
 #include <linux/ppp_channel.h>
 #include <linux/ppp_defs.h>
@@ -25,7 +24,7 @@
 #include <linux/ip.h>
 #include <linux/rcupdate.h>
 #include <linux/security.h>
-#include <linux/spinlock.h>
+#include <linux/xarray.h>
 
 #include <net/sock.h>
 #include <net/protocol.h>
@@ -34,6 +33,8 @@
 #include <net/route.h>
 #include <net/gre.h>
 #include <net/pptp.h>
+#include <net/net_namespace.h>
+#include <net/netns/generic.h>
 
 #include <linux/uaccess.h>
 
@@ -41,22 +42,33 @@
 
 #define MAX_CALLID 65535
 
-static DECLARE_BITMAP(callid_bitmap, MAX_CALLID + 1);
-static struct pppox_sock __rcu **callid_sock;
+static unsigned int pptp_net_id __read_mostly;
 
-static DEFINE_SPINLOCK(chan_lock);
+struct pptp_net {
+	/* bound sockets, indexed by local call id */
+	struct xarray chans;
+	/* where the search for a free call id starts */
+	u32 next_call_id;
+};
 
 static struct proto pptp_sk_proto __read_mostly;
 static const struct ppp_channel_ops pptp_chan_ops;
 static const struct proto_ops pptp_ops;
 
-static struct pppox_sock *lookup_chan(u16 call_id, __be32 s_addr)
+static struct pptp_net *pptp_pernet(struct net *net)
+{
+	return net_generic(net, pptp_net_id);
+}
+
+static struct pppox_sock *lookup_chan(struct net *net, u16 call_id,
+				      __be32 s_addr)
 {
+	struct pptp_net *pn = pptp_pernet(net);
 	struct pppox_sock *sock;
 	struct pptp_opt *opt;
 
 	rcu_read_lock();
-	sock = rcu_dereference(callid_sock[call_id]);
+	sock = xa_load(&pn->chans, call_id);
 	if (sock) {
 		opt = &sock->proto.pptp;
 		if (opt->dst_addr.sin_addr.s_addr != s_addr)
@@ -69,64 +81,60 @@ static struct pppox_sock *lookup_chan(u16 call_id, __be32 s_addr)
 	return sock;
 }
 
-static int lookup_chan_dst(u16 call_id, __be32 d_addr)
+static bool lookup_chan_dst(struct net *net, u16 call_id, __be32 d_addr)
 {
+	struct pptp_net *pn = pptp_pernet(net);
+	XA_STATE(xas, &pn->chans, 0);
 	struct pppox_sock *sock;
 	struct pptp_opt *opt;
-	int i;
+	bool found = false;
 
 	rcu_read_lock();
-	i = 1;
-	for_each_set_bit_from(i, callid_bitmap, MAX_CALLID) {
-		sock = rcu_dereference(callid_sock[i]);
-		if (!sock)
+	xas_for_each(&xas, sock, MAX_CALLID) {
+		if (xas_retry(&xas, sock))
 			continue;
 		opt = &sock->proto.pptp;
 		if (opt->dst_addr.call_id == call_id &&
-			  opt->dst_addr.sin_addr.s_addr == d_addr)
+		    opt->dst_addr.sin_addr.s_addr == d_addr) {
+			found = true;
 			break;
+		}
 	}
 	rcu_read_unlock();
 
-	return i < MAX_CALLID;
+	return found;
 }
 
+/* Returns 0, -EBUSY when the call id is taken or none is free, or -ENOMEM. */
 static int add_chan(struct pppox_sock *sock,
 		    struct pptp_addr *sa)
 {
-	static int call_id;
-
-	spin_lock(&chan_lock);
-	if (!sa->call_id)	{
-		call_id = find_next_zero_bit(callid_bitmap, MAX_CALLID, call_id + 1);
-		if (call_id == MAX_CALLID) {
-			call_id = find_next_zero_bit(callid_bitmap, MAX_CALLID, 1);
-			if (call_id == MAX_CALLID)
-				goto out_err;
-		}
-		sa->call_id = call_id;
-	} else if (test_bit(sa->call_id, callid_bitmap)) {
-		goto out_err;
-	}
+	struct pptp_net *pn = pptp_pernet(sock_net(&sock->sk));
+	u32 call_id = sa->call_id;
+	int err;
 
+	if (call_id)
+		err = xa_insert(&pn->chans, call_id, sock, GFP_KERNEL);
+	else
+		/* MAX_CALLID itself is only bound on request */
+		err = xa_alloc_cyclic(&pn->chans, &call_id, sock,
+				      XA_LIMIT(1, MAX_CALLID - 1),
+				      &pn->next_call_id, GFP_KERNEL);
+	if (err < 0)
+		return err;
+
+	sa->call_id = call_id;
 	sock->proto.pptp.src_addr = *sa;
-	set_bit(sa->call_id, callid_bitmap);
-	rcu_assign_pointer(callid_sock[sa->call_id], sock);
-	spin_unlock(&chan_lock);
 
 	return 0;
-
-out_err:
-	spin_unlock(&chan_lock);
-	return -1;
 }
 
 static void del_chan(struct pppox_sock *sock)
 {
-	spin_lock(&chan_lock);
-	clear_bit(sock->proto.pptp.src_addr.call_id, callid_bitmap);
-	RCU_INIT_POINTER(callid_sock[sock->proto.pptp.src_addr.call_id], NULL);
-	spin_unlock(&chan_lock);
+	struct pptp_net *pn = pptp_pernet(sock_net(&sock->sk));
+
+	/* 0 for a socket that was never bound; no socket is ever stored at 0 */
+	xa_erase(&pn->chans, sock->proto.pptp.src_addr.call_id);
 }
 
 static struct rtable *pptp_route_output(const struct pppox_sock *po,
@@ -368,7 +376,8 @@ static int pptp_rcv(struct sk_buff *skb)
 		/* if invalid, discard this packet */
 		goto drop;
 
-	po = lookup_chan(ntohs(header->call_id), iph->saddr);
+	po = lookup_chan(dev_net(skb->dev), ntohs(header->call_id),
+			 iph->saddr);
 	if (po) {
 		skb_dst_drop(skb);
 		nf_reset_ct(skb);
@@ -402,9 +411,8 @@ static int pptp_bind(struct socket *sock, struct sockaddr_unsized *uservaddr,
 		goto out;
 	}
 
-	if (add_chan(po, &sp->sa_addr.pptp))
-		error = -EBUSY;
-	else
+	error = add_chan(po, &sp->sa_addr.pptp);
+	if (!error)
 		sk->sk_state |= PPPOX_BOUND;
 
 out:
@@ -429,7 +437,8 @@ static int pptp_connect(struct socket *sock, struct sockaddr_unsized *uservaddr,
 	if (sp->sa_protocol != PX_PROTO_PPTP)
 		return -EINVAL;
 
-	if (lookup_chan_dst(sp->sa_addr.pptp.call_id, sp->sa_addr.pptp.sin_addr.s_addr))
+	if (lookup_chan_dst(sock_net(sk), sp->sa_addr.pptp.call_id,
+			    sp->sa_addr.pptp.sin_addr.s_addr))
 		return -EALREADY;
 
 	lock_sock(sk);
@@ -644,19 +653,43 @@ static const struct gre_protocol gre_pptp_protocol = {
 	.handler = pptp_rcv,
 };
 
+static __net_init int pptp_init_net(struct net *net)
+{
+	struct pptp_net *pn = pptp_pernet(net);
+
+	xa_init_flags(&pn->chans, XA_FLAGS_ALLOC1 | XA_FLAGS_ACCOUNT);
+
+	return 0;
+}
+
+static __net_exit void pptp_exit_net(struct net *net)
+{
+	struct pptp_net *pn = pptp_pernet(net);
+
+	/* a failed bind() can leave empty nodes behind */
+	xa_destroy(&pn->chans);
+}
+
+static struct pernet_operations pptp_net_ops = {
+	.init = pptp_init_net,
+	.exit = pptp_exit_net,
+	.id   = &pptp_net_id,
+	.size = sizeof(struct pptp_net),
+};
+
 static int __init pptp_init_module(void)
 {
 	int err = 0;
 	pr_info("PPTP driver version " PPTP_DRIVER_VERSION "\n");
 
-	callid_sock = vzalloc(array_size(sizeof(void *), (MAX_CALLID + 1)));
-	if (!callid_sock)
-		return -ENOMEM;
+	err = register_pernet_subsys(&pptp_net_ops);
+	if (err)
+		return err;
 
 	err = gre_add_protocol(&gre_pptp_protocol, GREPROTO_PPTP);
 	if (err) {
 		pr_err("PPTP: can't add gre protocol\n");
-		goto out_mem_free;
+		goto out_unregister_pernet;
 	}
 
 	err = proto_register(&pptp_sk_proto, 0);
@@ -677,8 +710,8 @@ out_unregister_sk_proto:
 	proto_unregister(&pptp_sk_proto);
 out_gre_del_protocol:
 	gre_del_protocol(&gre_pptp_protocol, GREPROTO_PPTP);
-out_mem_free:
-	vfree(callid_sock);
+out_unregister_pernet:
+	unregister_pernet_subsys(&pptp_net_ops);
 
 	return err;
 }
@@ -688,7 +721,7 @@ static void __exit pptp_exit_module(void)
 	unregister_pppox_proto(PX_PROTO_PPTP);
 	proto_unregister(&pptp_sk_proto);
 	gre_del_protocol(&gre_pptp_protocol, GREPROTO_PPTP);
-	vfree(callid_sock);
+	unregister_pernet_subsys(&pptp_net_ops);
 }
 
 module_init(pptp_init_module);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
