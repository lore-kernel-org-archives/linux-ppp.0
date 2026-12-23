Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037135;
	b=wF01UE/SHocJxNqTMraqzYVIe/C1TcOvorrWrcAjq5M08fanqky14P+UDnX9emwS2Rq4
	 tAWm11J2dP4t5LVf2JVh1WApI3VUq+1CA89tE1HlDUOVtJhESE+rZDAl8X7ooRl26W59p
	 5s/dXcnB+/oqfbfoF6XfxlXxiBHKOMs/yS1ffoBiAOA15ELqVkhtnB5H8zHhQrE+b2dns
	 L+zvaMKemoj0FFSAlZVOV1hZg/hBioDFAoMtohCXxRFNAiJlzZnf9NaMu1owVYeeqq/ST
	 3666YZkculwkgmTm02bOjYc4rcun4sy97pRBDFOPRO7AH9uGg6d+u+28F33hDGU6qiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=NZrD7xteoBgXemW9b55TwEypUOp722POKasz6IfX0JZGtKmIU77EFgYEiv7zv8FNuhZq
	 Ls+1EgtQtO6N1j6GZ3zFwJKHqOHJL1II+mLqy097f/G04Pjm8SZ3ozgVV3p3CDqBHya2/
	 BNKO9GCp2w6GPZxcoSR6HJzW/+gkqXQR57H83vbIxok3uf6hQ1l5UblyCMDMakCslgqGo
	 QDvoi+IoCUUEfrKGQ1DvmMthgBQYTjcq/0is6p19GWpd0Zpe8dkifZIE9Xk2jlgmaxkNC
	 Cw3nHTUC4+d08fqcC7HJWOuLP3SyLcAz8EKo16C9nOpNNrowxuq58eHkgpYVBjpufpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zecuc019;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCB8606A333;
	Wed, 23 Dec 2026 14:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zecuc019
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F1921F000D9;
	Wed, 23 Dec 2026 14:45:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798037135;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zecuc019xv3HDfMhFto6bZPuHvzU4BaGb5po5qS/R7MJmXGp6HQwvLl1izhjP+/FJ
	 dTDIht84EdbqWdjvdYA2wS9jqST0qoMhencVX5l8oMKUD+ncoZ6rYUxlVAcIsTpXM+
	 WZFHB9vDLuVn0Gd7X9aB1cb7Jda+v/mOrGYBXRNWbPGp38RkORzHbfRSq9dLixqfon
	 9In102O2D/IMC6HxtkI8waZJCHqvBeg9a23s1C196OO8xQiayNini2Sy8zXg1xxZfN
	 oCW+b7JuzYIKnRZKaUljt8GeUMooTMj3jp+acXdobyu/ntC4nmSFJ5COWCXBJiKxzi
	 p6Uj+3Fdl8hRA==
From: netdev-bot+sinfo@kernel.org
To: Weibin Lin <linwb@buaa.edu.cn>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Qingfang Deng <qingfang.deng@linux.dev>, linux-ppp@vger.kernel.org,
 netdev@vger.kernel.org
Subject: 
 Re: [PATCH net 0/2] ppp: fix PPPIOCSMRU OOB write and SIOCGPPPCSTATS UAF
Date: Wed, 23 Dec 2026 14:45:34 +0000
Message-ID: <179803713463.3287.7141565944321986515@kernel.org>
In-Reply-To: <20261223143831.1180197-1-linwb@buaa.edu.cn>
References: <20261223143831.1180197-1-linwb@buaa.edu.cn>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
