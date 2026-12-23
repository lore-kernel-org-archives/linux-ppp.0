Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036743;
	b=X55famE4wL36b1BuEWp2qI7lY/SVtT29SlixHt1MthGI0sNnsLOk8ZkXNwwJYSBQPTCD
	 Iza6NFBQmdatyyyg/ekovqC7WZya9TIIDW+fpZ3HigTYIznKFjAXqkNVxQ4EYThncSDRC
	 7ZS8x8YDBIlhx3518yPBnURoTattRB++RuhlHU+WtV4TSIFNbV03Jhd/MeMtYTG2UaeTw
	 pfrZd874SMXFgUeLXC6Yc8VoSPnzc6Nnn5AW7A0yhesG+psRPPdIcbpmPuIe1Sk2J1v/V
	 wjQ6Cu8NopzHYbkppEFy9Xsw9+0ezdf1ULM9AfiSFaSiZW0yRZMq/ZJF4TD8kUE0W1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036743;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=aaGRmAJ9yvzYTWJ2+1ngyhA5aHxfyf3d6uDxH5muVGI=;
	b=YDeQ28LmHhWKe6fKkaYDDByuxCE2aQlSj7C/XpHygu0KtOePYNUQepum37eVgyzwQMVm
	 Yhajo5gaPdLrDhbca0vUoIBu4Rn1Is2oyNjzsFT4oUNk/XNUG/LN1QH3dqbWYFXxiBGFG
	 bx1Z12BUXgXMR1lXkzjw9EWvj2IHGnz4FF1VgVFdISCMY0J8hHThqaKBtxc5W59rqHbpP
	 dYOlyFWClpDSyL+EXAGHks0Wa8xfFHkILuZ+0nv6y+hEm7/ju6HkkdNEyoPeKgFkwvTJY
	 B9ZhyHew8oiqsQRIb6DqGZ3RqkKEy9Su/e+nQPZv4zZC015zkkAfrl9hivmXiFb3YHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=buaa.edu.cn;
	spf=pass smtp.mailfrom=buaa.edu.cn;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E09AD606A31F;
	Wed, 23 Dec 2026 14:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E09AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=buaa.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=buaa.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=buaa.edu.cn; s=buaa; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=aaGRmAJ9yv
	zYTWJ2+1ngyhA5aHxfyf3d6uDxH5muVGI=; b=tYAD50myfwKhPfv04YvaQBtAdk
	likH12guPMCjlBEGtFGuL8pvSQtlOXb5lA6ryJG6mf/M1UbInjqVofHU+SEFcd2t
	T2vaZQEJS15xJVIkilpyKQrWFql9Mt9x4Tdqagx9jeiX2egOt+WyMuhsiSV3WBCh
	AaPLz+/G1iT+pRAak=
Received: from avagnes-System-Product-Name.tail61c097.ts.net (unknown [10.134.99.1])
	by coremail-app1 (Coremail) with SMTP id OCz+CgBH08f03CtrL2kZAA--.17175S2;
	Wed, 23 Dec 2026 22:38:44 +0800 (CST)
From: Weibin Lin <linwb@buaa.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Qingfang Deng <qingfang.deng@linux.dev>,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	Weibin Lin <linwb@buaa.edu.cn>
Subject: [PATCH net 0/2] ppp: fix PPPIOCSMRU OOB write and SIOCGPPPCSTATS UAF
Date: Wed, 23 Dec 2026 22:38:29 +0800
Message-ID: <20261223143831.1180197-1-linwb@buaa.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:OCz+CgBH08f03CtrL2kZAA--.17175S2
X-Coremail-Antispam: 1UD129KBjvdXoWrur1fAFy3Gr1UGrWrXrW5ZFb_yoWkJrg_uw
	s7ur9rJw45KF4ayF1qkr48ZFW3GF48WF1Dt3ZFvFy3AF1rJryfXrWvyr13CF1fWF4aqws3
	CF1Sv34fC3WjyjkaLaAFLSUrUUUUbb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbr8FIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK
	67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I
	0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x02
	67AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I
	80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCj
	c4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwCY02Avz4
	vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW7tr1UJr1l4I8I3I0E4IkC
	6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWw
	C2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_
	Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJV
	WUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIY
	CTnIWIevJa73UjIFyTuYvjfUouWlDUUUU
X-CM-SenderInfo: l2esjiatqriqpexdthxhgxhubq/

This series fixes two independent memory-safety bugs in drivers/net/ppp/:

1. PPPIOCSMRU in ppp_ioctl() accepts unchecked negative or oversized MRU
   values. A negative MRU underflows avail_out in z_decompress(), causing
   a deterministic slab-out-of-bounds write past the skb head buffer.
2. SIOCGPPPCSTATS in ppp_net_siocdevprivate() invokes comp_stat() and
   decomp_stat() without ppp_xmit_lock() / ppp_recv_lock(), racing with
   PPPIOCSCOMPRESS (ppp_set_compress()) or ppp_ccp_closed() and causing a
   slab-use-after-free.

Both fixes were verified against net/main (c7e9456f54e0) in QEMU/KVM
with KASAN, lockdep, and DEBUG_ATOMIC_SLEEP enabled. Tested C reproducers
for both bugs are available privately upon maintainer request.

Weibin Lin (2):
  ppp: validate MRU value in PPPIOCSMRU
  ppp: protect SIOCGPPPCSTATS against concurrent compressor changes

 drivers/net/ppp/ppp_deflate.c | 3 +++
 drivers/net/ppp/ppp_generic.c | 8 ++++++++
 2 files changed, 11 insertions(+)

base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.43.0

