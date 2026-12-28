Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473539;
	b=SI2mJbG2jqs7L1A0WhWASICe7zsavKC7X7DU6G0xna6OYsf8xOUbIpH+1t4QAFbo51IY
	 lpUgCk3s41Eme9u51uvo/sdciMiQDpvQ840UfVVcdd1vW0HiRUgUoImjoln4v38UtQbi+
	 PyIaBFqagIJnGFbBacqvf4CKuJYX9MTGtRcaiCkBaiFW9gWpnwjFVb1ArCf4PkMf0Skie
	 k+FR8SpdMunCqsj0W39E1e0aFasB0H5knpetX/I6kW88JKUB7YTobo7qf4R42W3UR/mTQ
	 g6ffbA4CVFa9Jhwx1eTm7mcyTaGXsebBoAU5eUIpZN4CihKwtazQieln8pr4AnYSRTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473539;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mymGc1Js6cGgRgTSe3yDjilv77JIX2nUQeVbhWCQ8Q8=;
	b=UBrBhC5ZtrljkHsdbbh6n85AVmRG2SO0J8oUmmSMA3mvaikbpIu5HQD0tjngRabHbwYs
	 VubppmA+O5vfani42xqxwU8z/fWR22FolfuIJ2IQQlrAe3mptj4Da0fMn/oq0ZdVkoocj
	 sN85ySWpqaFMf6bUOw+8l6Q3/XXVqM6wqT4B78+hizfUwQDEzt2s/vzV2jfgO/jQnIX8S
	 1UXuqEv3Q/Ox9lBRomG7oeGb5cTv2xbWTPlkfNXdCnZzizD9r7dbmR566SIONBkKNx01C
	 VGjxwIU3Z9z2k+u+9N0sg5Fau93RWZGVdcOgqtM/4lZ5JHOe3t8igcxs0taBo/bqfYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IC+IskNY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8323F606A31F;
	Mon, 28 Dec 2026 15:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IC+IskNY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 989441F000D9;
	Mon, 28 Dec 2026 15:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473539;
	bh=mymGc1Js6cGgRgTSe3yDjilv77JIX2nUQeVbhWCQ8Q8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IC+IskNYd12TLAOR1vMKihp9tXbYbAN9QQIaoyOMNKZdSFug74H/g3vpJ7eQJsKFD
	 2+20RMfdvb9nn823eHqo4xrGc6hvauBQFhgmiluvloUZ0YSZwmAY7RNhhd3LYg3yh7
	 EK8Z3ySZG99gCnAWhSOcUDy8QJReExl07yK1HRjhSP6vP2hN3kqmUK8MxfzEA1BhR0
	 i+hAKo2jEy2xS6ZRzl5iir2wFnkxyTmSVCI+On+JV3CFliodYPSznSS589p1NaYZWF
	 hOiUkjGwEMqL3q/gMHKLsv2AarEo/c2e2eYxBn991NyibHTVDPFm73fMq+sAMYSqB9
	 aOCtsUM8p0Jww==
Subject: Re: [PATCH net v2] pptp: make the call id table per network namespace
From: netdev-bot+sashiko@kernel.org
To: soovwv@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-ppp@vger.kernel.org, qingfang.deng@linux.dev
Date: Mon, 28 Dec 2026 15:58:58 +0000
Message-ID: <179847353810.179043.13802590138222768973@kernel.org>
In-Reply-To: <20261224154936.323616-1-soovwv@gmail.com>
References: <20261224154936.323616-1-soovwv@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (3) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] pptp: del_chan() erases XA_ZERO_ENTRY at index 0 in
  XA_FLAGS_ALLOC1 XArray
- [Low] lookup_chan_dst() in drivers/net/ppp/pptp.c now scans up to and
  including call id 65535 and compares the destination of every bound…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  pptp_connect() in drivers/net/ppp/pptp.c still registers the PPP…
- [Medium] This problem wasn't introduced by this patch, but
  pptp_connect() in drivers/net/ppp/pptp.c looks up the route before it…
- [Medium] This problem wasn't introduced by this patch, but the
  duplicate-session check in pptp_connect() in drivers/net/ppp/pptp.c is…

--

pptp: make the call id table per network namespace

This patch replaces the global PPTP call id array and bitmap with one XArray
per network namespace. The receive path looks sockets up in the namespace of
the receiving device, while bind(), connect() and release() use the namespace
of the socket.

> diff --git a/drivers/net/ppp/pptp.c b/drivers/net/ppp/pptp.c
> index a797a0606f6b4..15bb2ae4b2216 100644
> --- a/drivers/net/ppp/pptp.c
> +++ b/drivers/net/ppp/pptp.c

[ ... ]

> @@ -69,64 +81,60 @@ static struct pppox_sock *lookup_chan(u16 call_id, __be32 s_addr)
>  	return sock;
>  }
>  
> -static int lookup_chan_dst(u16 call_id, __be32 d_addr)
> +static bool lookup_chan_dst(struct net *net, u16 call_id, __be32 d_addr)
>  {
> +	struct pptp_net *pn = pptp_pernet(net);
> +	XA_STATE(xas, &pn->chans, 0);
>  	struct pppox_sock *sock;
>  	struct pptp_opt *opt;
> -	int i;
> +	bool found = false;
>  
>  	rcu_read_lock();
> -	i = 1;
> -	for_each_set_bit_from(i, callid_bitmap, MAX_CALLID) {
> -		sock = rcu_dereference(callid_sock[i]);
> -		if (!sock)
> +	xas_for_each(&xas, sock, MAX_CALLID) {
> +		if (xas_retry(&xas, sock))
>  			continue;
>  		opt = &sock->proto.pptp;
>  		if (opt->dst_addr.call_id == call_id &&
> -			  opt->dst_addr.sin_addr.s_addr == d_addr)
> +		    opt->dst_addr.sin_addr.s_addr == d_addr) {
> +			found = true;
>  			break;
> +		}

[Severity: Low]
Can lookup_chan_dst() in drivers/net/ppp/pptp.c now match a socket that is
bound to call id 65535 but was never connected?

Such a socket still has an all-zero dst_addr, because add_chan() only sets
src_addr. A connect() with peer address 0 and peer call id 0 matches it, and
pptp_connect() returns -EALREADY although no session exists.

If that is the only unconnected socket bound in the namespace, the old loop
stopped at 65534 and the same request reached this check in pptp_connect():

	if (!opt->src_addr.sin_addr.s_addr || !sp->sa_addr.pptp.sin_addr.s_addr) {
		error = -EINVAL;
		goto end;
	}

The same false match already existed for call ids 1 to 65534, and only the
returned error code differs.

Would it make sense to skip sockets without PPPOX_CONNECTED or with a zero
dst_addr, or to check the supplied address before the lookup?

>  	}
>  	rcu_read_unlock();
>  
> -	return i < MAX_CALLID;
> +	return found;
>  }

[ ... ]

> @@ -429,7 +437,8 @@ static int pptp_connect(struct socket *sock, struct sockaddr_unsized *uservaddr,
>  	if (sp->sa_protocol != PX_PROTO_PPTP)
>  		return -EINVAL;
>  
> -	if (lookup_chan_dst(sp->sa_addr.pptp.call_id, sp->sa_addr.pptp.sin_addr.s_addr))
> +	if (lookup_chan_dst(sock_net(sk), sp->sa_addr.pptp.call_id,
> +			    sp->sa_addr.pptp.sin_addr.s_addr))
>  		return -EALREADY;

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
two concurrent connect() calls both get past this check in pptp_connect() in
drivers/net/ppp/pptp.c?

lookup_chan_dst() runs before lock_sock(sk) and holds only rcu_read_lock(),
while dst_addr is stored later under the connecting socket's own lock. With
two sockets A and B in one namespace connecting to the same peer address and
call id:

CPU0, connect() on A
    lookup_chan_dst() finds no match

CPU1, connect() on B
    lookup_chan_dst() finds no match

CPU0
    lock_sock(A);
    opt->dst_addr = sp->sa_addr.pptp;

CPU1
    lock_sock(B);
    opt->dst_addr = sp->sa_addr.pptp;

The check is not repeated after lock_sock(), and the two socket locks are
different, so both calls can return 0. Both sessions then send GRE packets
with independent sequence numbers to the same remote call.

The notes below the changelog mention the KCSAN report for the peer call id
read, but not that the -EALREADY check can be bypassed.

The dst_addr accesses in lookup_chan_dst(), lookup_chan() and pptp_connect()
are also plain reads and writes, without READ_ONCE() or WRITE_ONCE().

Could a per-namespace lock cover both the check and the dst_addr store?

>  
>  	lock_sock(sk);

[Severity: Medium]
This isn't a bug introduced by this patch, but is the route lookup further
down in pptp_connect() in drivers/net/ppp/pptp.c done with a zero
destination?

pptp_route_output() takes the destination from the socket:

	po->proto.pptp.dst_addr.sin_addr.s_addr,

pptp_connect() only fills that field in after the lookup:

	rt = pptp_route_output(po, &fl4);
	...
	po->chan.mtu = dst_mtu(&rt->dst);
	...
	error = ppp_register_channel(&po->chan);
	...
	opt->dst_addr = sp->sa_addr.pptp;

A second connect() on a connected socket returns -EBUSY before the lookup, so
daddr is 0 each time this path runs. ip_route_output_key_hash_rcu() then
picks the loopback device and a local route without a fib_lookup():

	if (!fl4->daddr) {
		fl4->daddr = fl4->saddr;
		...
		dev_out = net->loopback_dev;

As a result, the -EHOSTUNREACH check does not test whether the peer is
reachable, sk_setup_caps() caches the loopback route, and po->chan.mtu comes
from the loopback route instead of the path to the peer.

The multilink code in ppp_generic.c uses pch->chan->mtu to cap the fragment
size, so fragments can exceed the real path MTU.

pptp_xmit() does its own lookup per packet once dst_addr is set, so the data
path itself is not misrouted.

Should the peer address be passed to the route lookup in pptp_connect()?

[Severity: Medium]
This is also a pre-existing issue that this patch did not introduce, but
should pptp_connect() in drivers/net/ppp/pptp.c register the PPP channel in
the namespace of the socket as well?

It still calls:

	error = ppp_register_channel(&po->chan);

and ppp_register_channel() in drivers/net/ppp/ppp_generic.c uses the
namespace of the calling task:

	return ppp_register_net_channel(current->nsproxy->net_ns, chan);

With this patch, the call id table and the transmit route use sock_net(sk),
and the receive lookup uses the namespace of the receiving device.

If a PPTP socket is created and bound in namespace A, and connect() is called
by a task that has since moved to namespace B, the channel is placed in B.
PPP frames then flow between a PPP unit in B and the IP stack of A.

The CAP_NET_ADMIN check in ppp_unattached_ioctl() is made only against B, and
ppp_open() checks the capability only in the opener's own user namespace. For
an unprivileged task that uses a new user namespace, this still depends on
the permissions of the /dev/ppp node.

PPPoE and L2TP both pass an explicit namespace:

drivers/net/ppp/pppoe.c:
	error = ppp_register_net_channel(dev_net(dev), &po->chan);

net/l2tp/l2tp_ppp.c:
	error = ppp_register_net_channel(sock_net(sk), &po->chan);

Would ppp_register_net_channel(sock_net(sk), &po->chan) be the right call
here?

[ ... ]

> @@ -69,64 +81,60 @@ static struct pppox_sock *lookup_chan(u16 call_id, __be32 s_addr)
>  	return sock;
>  }
>  
> -static int lookup_chan_dst(u16 call_id, __be32 d_addr)
> +static bool lookup_chan_dst(struct net *net, u16 call_id, __be32 d_addr)
>  {
> +	struct pptp_net *pn = pptp_pernet(net);
> +	XA_STATE(xas, &pn->chans, 0);
>  	struct pppox_sock *sock;
>  	struct pptp_opt *opt;
> -	int i;
> +	bool found = false;
>  
>  	rcu_read_lock();
> -	i = 1;
> -	for_each_set_bit_from(i, callid_bitmap, MAX_CALLID) {
> -		sock = rcu_dereference(callid_sock[i]);
> -		if (!sock)
> +	xas_for_each(&xas, sock, MAX_CALLID) {
> +		if (xas_retry(&xas, sock))
>  			continue;
>  		opt = &sock->proto.pptp;
>  		if (opt->dst_addr.call_id == call_id &&
> -			  opt->dst_addr.sin_addr.s_addr == d_addr)
> +		    opt->dst_addr.sin_addr.s_addr == d_addr) {
> +			found = true;
>  			break;
> +		}
>  	}
>  	rcu_read_unlock();
>  
> -	return i < MAX_CALLID;
> +	return found;
>  }
>  
> +/* Returns 0, -EBUSY when the call id is taken or none is free, or -ENOMEM. */
>  static int add_chan(struct pppox_sock *sock,
>  		    struct pptp_addr *sa)
>  {
> -	static int call_id;
> -
> -	spin_lock(&chan_lock);
> -	if (!sa->call_id)	{
> -		call_id = find_next_zero_bit(callid_bitmap, MAX_CALLID, call_id + 1);
> -		if (call_id == MAX_CALLID) {
> -			call_id = find_next_zero_bit(callid_bitmap, MAX_CALLID, 1);
> -			if (call_id == MAX_CALLID)
> -				goto out_err;
> -		}
> -		sa->call_id = call_id;
> -	} else if (test_bit(sa->call_id, callid_bitmap)) {
> -		goto out_err;
> -	}
> +	struct pptp_net *pn = pptp_pernet(sock_net(&sock->sk));
> +	u32 call_id = sa->call_id;
> +	int err;
>  
> +	if (call_id)
> +		err = xa_insert(&pn->chans, call_id, sock, GFP_KERNEL);
> +	else
> +		/* MAX_CALLID itself is only bound on request */
> +		err = xa_alloc_cyclic(&pn->chans, &call_id, sock,
> +				      XA_LIMIT(1, MAX_CALLID - 1),
> +				      &pn->next_call_id, GFP_KERNEL);
> +	if (err < 0)
> +		return err;
> +
> +	sa->call_id = call_id;
>  	sock->proto.pptp.src_addr = *sa;
> -	set_bit(sa->call_id, callid_bitmap);
> -	rcu_assign_pointer(callid_sock[sa->call_id], sock);
> -	spin_unlock(&chan_lock);
>  
>  	return 0;
> -
> -out_err:
> -	spin_unlock(&chan_lock);
> -	return -1;
>  }
>  
>  static void del_chan(struct pppox_sock *sock)
>  {
> -	spin_lock(&chan_lock);
> -	clear_bit(sock->proto.pptp.src_addr.call_id, callid_bitmap);
> -	RCU_INIT_POINTER(callid_sock[sock->proto.pptp.src_addr.call_id], NULL);
> -	spin_unlock(&chan_lock);
> +	struct pptp_net *pn = pptp_pernet(sock_net(&sock->sk));
> +
> +	/* 0 for a socket that was never bound; no socket is ever stored at 0 */
> +	xa_erase(&pn->chans, sock->proto.pptp.src_addr.call_id);
>  }
>  
>  static struct rtable *pptp_route_output(const struct pppox_sock *po,

[Severity: Medium]
Can this xa_erase() in del_chan() in drivers/net/ppp/pptp.c remove the
XArray's own reserved entry at index 0?

The comment is right that no socket is ever stored at 0, but the array is
initialized with XA_FLAGS_ALLOC1. When the first call id is bound,
xas_create() expands the empty tree with XA_ZERO_ENTRY in slot 0 and
xas_expand() clears XA_FREE_MARK for that slot, so index 0 is not empty
while any socket is bound in the namespace.

If an unbound PPTP socket is then closed, src_addr.call_id is 0 and
del_chan() calls xa_erase(&pn->chans, 0). In xas_store(), xas_load()
returns XA_ZERO_ENTRY rather than NULL, so there is no early return:
xas_init_marks() sets XA_FREE_MARK on slot 0 and the reserved entry is
overwritten with NULL.

Once the remaining bound sockets are closed, node->count drops to 0
instead of stopping at 1 with the reserved entry left. xas_delete_node()
then frees the root node without going through xas_shrink(), and
XA_FREE_MARK stays set in xa->xa_flags on an empty array. The next
xas_expand() sees that mark and skips clearing it for slot 0, so the
slot is marked free even though it holds XA_ZERO_ENTRY again.

The visible effect looks small. add_chan() never asks for index 0, and
xa_load() and xas_retry() both hide the zero entry, so this does not
crash, leak memory or hand out call id 0. It does leave the free marks
inconsistent, so a search for a free call id can descend into the first
leaf when ids 1 to 63 are all in use. Closing an unbound socket also
modifies the shared tree when it has nothing to remove.

Would it be better to skip the erase for a socket that was never bound?
For example:

	if (sock->proto.pptp.src_addr.call_id)
		xa_erase(&pn->chans, sock->proto.pptp.src_addr.call_id);

The comment above it could then say that index 0 is reserved by
XA_FLAGS_ALLOC1.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224154936.323616-1-soovwv%40gmail.com
