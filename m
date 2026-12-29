Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509008;
	b=qMdhTplybjuQLaIhQ7jPj6CDlwrBH2m9lE01cBN6CP1GdJpxtkkbcOt0yRAKCCzAlsSs
	 p75B64yrSDLj8ukk+lB1moe0em/IIHrIBW+vNeZmSxf6Xyo6ZnzzJ+l+a4Wi/+r64A4Rv
	 h+DVet0NvFcaOobsd2c/S5uURo4AEAZdB7/VDMN9RV42N+kAFcbYOQUqupPnPo4PZ7K/3
	 mCjF1DtSInDRTqKvGhMKDvWQ41NwnbCA3eGDGdedoa3c6gw3FY+B6+UfHa8lmQ1ZoRGYP
	 u/ECdHS+xZqKUEezq4jmDOgBeWzKAgRhOuTQoWKsVuhUGSz/zqkHIvlhWHHovZqJFiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7AWyzbY8ePvKf0LoK/IROsBLqKAGznsh1XTdj7FacYU=;
	b=tTqwniMpcNr0Bpa8nLJVYzql42d42LwIPGxlECHeg+i7XUvMf0OLs/D3yZqKbf/cYaNo
	 yMiBlNuXq2ifeIrGpncyqlLtYvYFbbasw4TF3pmf5erNoCEIcPYI/3lC0zSZLz1gk7jYa
	 vNnI5whu8lD82/004V0uPlhXWv8z4Q+kjILobagDaXHxM2jqd3MvV8IbKGisC2mzhcDfJ
	 H3dw+ROFyWvyT5hBTXLeYov1h00T5rhnuWgs05apjhURGZdlibX1Q3kPjvofUAvDKwmVA
	 7DNWoRGwJMuBdbEir5HcuzNronriCXHy8pfNmQMhIJy7/z6QBu8jFVBaEtVerwFFH1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZhOUpq3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3150F606A31F;
	Tue, 29 Dec 2026 01:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZhOUpq3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C27F11F000D9;
	Tue, 29 Dec 2026 01:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798509007;
	bh=7AWyzbY8ePvKf0LoK/IROsBLqKAGznsh1XTdj7FacYU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=aZhOUpq3aOaXsuJ4ZpRGMp50sINXniJOlwjeysasmBMkYTCnasg4Do0eavkkjYh1T
	 CHtWEM86fMjOjY4I7+en5wSND3RVwsHe/xNCnLrp6b+IDw+ayVyLD4WtzaBvIRLiuC
	 0v1BawzQL+Krf6mecBk3+Nxpco8IsoWAclUt+DslzsxaD2I9wxIJDb+RkIGovsT5De
	 7eYuY0AFlxxQsPiByZ1dqRWv5Foh7Kn875pz8s2SEQId1Uf1jwVTLoKLgFmCvOc6mU
	 h18MPC1dydzLoHo43lRmRI9QFlY7PZyGZ3mPAu8BGYm0y+okUff7EG0Cy1nWGKEN3y
	 aCUhQ3wPSd2Xw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C8B393106A;
	Tue, 29 Dec 2026 01:50:07 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] ppp: fix the stats ioctls racing with state
 changes
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850900629.2112970.17696501760224676669.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 01:50:06 +0000
References: <20261217090528.3993062-1-zhangjiayi1014@gmail.com>
In-Reply-To: <20261217090528.3993062-1-zhangjiayi1014@gmail.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kaixuan.li@ntu.edu.sg,
 norbert@doyensec.com, qingfang.deng@linux.dev, linux-ppp@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 09:05:26 +0000 you wrote:
> The two PPP stats ioctls read compression state that other ioctls can
> free at the same time. Norbert Szetei reported both races in June with
> one patch that took the transmit and receive locks in the stats paths:
> https://lore.kernel.org/all/CF6F0CC7-C448-406B-8E24-2025AD585D18@doyensec.com/
> 
> Paolo Abeni did not want statistics to block those paths, suggested
> RCU, and asked for two separate patches:
> https://lore.kernel.org/all/f81d25c6-4b14-4e48-a230-2d41a036a065@redhat.com/
> 
> [...]

Here is the summary with links:
  - [net,1/2] ppp: serialize SIOCGPPPCSTATS with compressor changes
    https://git.kernel.org/netdev/net/c/0989fcc689ce
  - [net,2/2] ppp: free the old VJ state after an RCU grace period
    https://git.kernel.org/netdev/net/c/10ded160fdbb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


