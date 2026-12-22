Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975610;
	b=41xTV1YHFjfP4Kyd/asXMGCzCj+MAjQU1gndVUUAJUlGp2a1Qo7eMsMIZvWcPQnbDQ0t
	 CiPD8Qk3lc4vo/dP70dnXhqLio1MGaEFPSTZKo0zXgtettDEBi4Kcg330vS7zReuckjn1
	 m/ygmASyNmK+FzzqJTb8oXKYgov4sd+zZ7JfJwDdGqUG5ZiZQifPFQg1ubEvT/ISxr0za
	 GS9W+TDpjwVWArHw59dK+m2m7lDv20QZRuuPNCYPjgor6n/JOdiDb5GHi70PdqgkJtt2d
	 fQDDp2tf0jUrAyOX7/q9SSv+GnwEzuivNfaOCPUaiYrBW3127Eo+XUUh+TCggGnB7NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975610;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=goB3dcHjrhGWqXt+oZzxM9SNQ4AfJRk/pRKSu1Rh0C4=;
	b=mGItkX+P/XUUlZDgr1nu4AwAJEaCeRQATxxKEy1jDH8MfTUH7uFko4WmzJxKHHrY5U50
	 NA+oNXZnBlpqb0li6XHgQBapI5F8Bu2Tec62bkyJ9eErvAZtg2liFiBWuGNDrEkTq+Tz2
	 g2fqbIL++0lrK2XB/ki4DeYtxAP6CfsnPdX7oQhGb1rNHVpO+p9zh1f6NdTSF6rUgmPOh
	 QOIDIsddT5JFWrdEPpyqMVsqM8LfIhjei2YILbBBrfdfYHvwbvejvqHl890US2URjv7+G
	 aYSOUUP2HO+b/CNRdi0jWT89AUgHpCeuhS8HRLJL9GMEee4Z8bRDxzOIgDWp5EiUdaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVPNf70z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50FC606A33B;
	Tue, 22 Dec 2026 21:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVPNf70z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7838C1F000D9;
	Tue, 22 Dec 2026 21:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975610;
	bh=goB3dcHjrhGWqXt+oZzxM9SNQ4AfJRk/pRKSu1Rh0C4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KVPNf70zE0s6Y9BQS8nGhSsjXzs8zdwx7+dzbhBKL3WpqscpJAXcI63vQbKY6Dzrv
	 J4Ws0ZQSXjko04NnG1Dy9oT9beXUqSdcA/e7aTcs1+o3Eo03+FpvFEDm1SdAP/bsW2
	 ZQ+arpbdl5uxc+/qud8/mTTTiPl/qKiymnF3fEnrmj7fcAWtAY+ehb5u6trGVmnz+L
	 Jz4WYb+CxJkTPprPZdPnY7pU0O6CkKPkoviYj9GJzmnd0NBFUNNVL0c/bRtTJGKIAb
	 +uuB4yRpy9R4aL4pvjAsWyEp3tH1FpMPtb/Q3H9ZgjoRFmij/wn5tB5oTZTNMFRACr
	 zQX7qOb15xkSQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FBAC3808236;
	Tue, 22 Dec 2026 21:40:10 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net] ppp: prevent reconnecting channel during unregister
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797560904.1300017.14300706285312402976.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 21:40:09 +0000
References: 
 <20261213-ppp-fix-unregister-connect-race-v1-1-448e1738143b@yandex.ru>
In-Reply-To: 
 <20261213-ppp-fix-unregister-connect-race-v1-1-448e1738143b@yandex.ru>
To: Slava Birin <slavabirin1@yandex.ru>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, linux-ppp@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, dqfext@gmail.com,
 syzbot+3b775de8f788645b9a61@syzkaller.appspotmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 13 Dec 2026 01:42:33 +0100 you wrote:
> From: Slava Birin <slavabirin1@yandex.ru>
> 
> After commit 6a196e83a1a7 ("ppp: disconnect channel before nullifying
> pch->chan"), ppp_unregister_channel() calls ppp_disconnect_channel()
> before clearing pch->chan. Between those steps, a concurrent
> PPPIOCCONNECT can still re-attach pch to a ppp unit because pch->file.dead
> is not set yet and pch->chan is still non-NULL. Clearing pch->chan then
> causes a NULL pointer dereference in ppp_push(). Similarly, dropping
> pch->upl before list_del_rcu() in ppp_disconnect_channel() allows a
> concurrent disconnect to race with unregister before synchronize_net()
> completes.
> 
> [...]

Here is the summary with links:
  - [net] ppp: prevent reconnecting channel during unregister
    https://git.kernel.org/netdev/net/c/b8aecee0ad8f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


