Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498345;
	b=elxMklJ+KlHYEGMWJ/0+GUdhfDnJ+BJ6ooayU2pTidpwaOZbhVRbZieTFfAEmvf0W10r
	 G9N81D7NpYKu8qlxS8eVuSIfvEKEb1X7dzTKBu3tvYFf790aNMrMCXbpZSaq6xy4S/f84
	 HJVM/uLvsnv+GVEXWSqbAbK2qLRm55SVpYIbK9mCz2T7jPX2tTcvqUOZsQF7f+AHEUKh4
	 fLoUV9ytdjMgla+CF6kIQ7OwvpjcsNCH2pw7RaflF7w1wRIstb8vId1n+LNct5+oewKTW
	 jN7T7I2UjsyOC72zbjDRPrL3nyjUqfD46QX2V8KvBk1TVRl0vLdSs+B/sAe9jPEGrGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9jX0THdBxnQCXyeFdVmHTRKW1gMfaJ8oliW7sUIhu2w=;
	b=djtno4hAkTcv64I1zMBrriGEGicQCPmFNrxwXMUFhsIFQR65qHlmWRzYmeHmRFT2PEJa
	 CW6OqX0adGWQ0gPsVK9wNBNGshY9Xn7TkJwpWha0BVq0tFm65otsyibX5+IN9/Gri0JdP
	 nEY81ZKJ11sKUJgOP6enuNdeaYrCKXQYX3gx0EfYzmHAq7iWlhM1WL3sysxhU1/5Ehvfl
	 MORzfCABzuC1hs8un8B6H1Ad28+8K6AW1M/UziDiciWD8L8vvp0CkC7K1nUwDboIrsaVm
	 ph/aZiLB+TwugKJkxBuwK7IzGZ0aUlsaaag8HJ30Nzpqi8u7N1ZKDZnu6uM8Tc1bBeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wafWdOU1;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF4B606A31D
	for <linux-ppp@vger.kernel.org>; Thu, 17 Dec 2026 09:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wafWdOU1
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso375939eec.1
        for <linux-ppp@vger.kernel.org>; Thu, 17 Dec 2026 01:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498343; x=1798103143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9jX0THdBxnQCXyeFdVmHTRKW1gMfaJ8oliW7sUIhu2w=;
        b=wafWdOU1IvGQvrYIAJS173iP8I242Oq8OovWY0YYtC3cm9t+4JBl5kGczpOP3W4Ym8
         q72eFtsKcLslF4RIIT1UtC8CYGkiQ/WxLPqNoQ+bP8B4B8dFjoU9rH1IBVsPqeFiNXsY
         cfW4a/L0ie2TSY4anlO5/M7vlR0mmufdOkqUZTxbQbXMDNf9EBQrmWorGhDaZ0+/QUZs
         DpHOjQwV5b5FrpQRQZh+Lux1tPoq2tzHgpCVUhwbWMOOajcvqqHydIuzQJ4Mt6sfHp6s
         8rV0rW5MeQlUnkZR/1AxyxpHj6z+TDcmVTmcSctIMxatCnDy+KtQFaLM8Pq37d4yHsBr
         kZ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498343; x=1798103143;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jX0THdBxnQCXyeFdVmHTRKW1gMfaJ8oliW7sUIhu2w=;
        b=zCzVIeN6fkoo3xL1VPjZY8/M2lQtcGBQS/6kMQ+9hnkSt6gaP41dikcBEvjJChRciq
         q+B77y0PaPNulmGfpQS3jseIBVTlDOFUmLY9btk0J0lRAtAdD5mSEZjM2lyAB9LeFwnS
         qKgbY4Q6sy2LPbQ0pkPKwnygNO5vKSn7X1qroI5R4b0x6JRtD8Y1YtzWepHG0msA+9Cg
         4l4BVT5FrumYZzkHu2DlqRZhRf0fU4ngErEMi3JB0c0bo049IuNYR/LLY11JtlOUamRf
         9Pzl54sbX2ZODBw2jTj7/g4btLpBBP+oQhMiRDVh1bCmWn4lSNXgG6s6T2qEDugKgDh+
         glkw==
X-Forwarded-Encrypted: i=1; AL+hErFmAJnE5sS+K/bHXVeGbVkzsKodVWkYv8iJRsyxZXUS7yv7xHlvGFRN737VsC5pWRq5ygevgt3Fn4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uE32MYRkfKB4zWZFW3ivpeUPDUnA0x74FpT4DX0VSm6bt6tk3Yn
	JGWBf9nbS0EwjVW5nj+hN5SQOHAji3SuO/cBIy2CpIgCn8C+wodpCOuk
X-Gm-Gg: AZFdTZfMg3TGToQ+v34DZioYPPQhR3I+EarCLlRCMbfyV4ZsOlDujFN9uSxqZpum+AN
	Ky0CsuYH4Z5WbBTGUrXtbxct6ZjCb9NP5nByQqc5TiKGD2rpNUAu1fGPHxICD8DiXMGkpJh4fn0
	u+uYNONUTLrUk/6vwVUYdHUJ9an9RIdTn6WTzrloVdgTEF9R/MwAQiqG4BdtfpalgRa+cMYIL1j
	jkpdIdhaBUycr+onSzQQCXxmZLe4CzIYObXfkbGvFro7P/zApRIUY3wUFwLvYkNGwDzMg1TJswr
	r9mbHFb1sATsJbKqkzZMUAz71iTdY6RTCmhq08tTv7nYIHFPjQQ+fkoeteS9NUQPKsGTHbHhUjP
	+lydRWubYxAvFNZTy/BmMqxgBkEONb74VZwLrDIEXsfGlbW5xMj8lir+4KYh91d3CBOFCc807m+
	XUUpmGMeFMWb5ZpdXmcwWUpDxNY1qfuKKw0BfokMj58umRRz1GqZxfZ+GgG4drDEpHzuHi9rxxp
	G3FHHrr45Hs+yynnTkaKzd7MEaUqJnSSMXXDvK9zqEWB32bO2bfV79le8Zwb32nClgUnpP6g0/l
	ySz7ZC48ZfEl5Gb+Mh3FvqzgEY1uDzmcZzWOCe2M0GNGbwchw0j0VozHCQmEhV7x5ZIJjelZFcG
	qaM8=
X-Received: by 2002:a05:7300:6c2b:b0:386:cf0c:8482 with SMTP id 5a478bee46e88-38a72622cc8mr1559117eec.24.1797498343413;
        Thu, 17 Dec 2026 01:05:43 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm6399718eec.23.2026.12.17.01.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:05:42 -0800 (PST)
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
Subject: [PATCH net 0/2] ppp: fix the stats ioctls racing with state changes
Date: Thu, 17 Dec 2026 09:05:26 +0000
Message-ID: <20261217090528.3993062-1-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The two PPP stats ioctls read compression state that other ioctls can
free at the same time. Norbert Szetei reported both races in June with
one patch that took the transmit and receive locks in the stats paths:
https://lore.kernel.org/all/CF6F0CC7-C448-406B-8E24-2025AD585D18@doyensec.com/

Paolo Abeni did not want statistics to block those paths, suggested
RCU, and asked for two separate patches:
https://lore.kernel.org/all/f81d25c6-4b14-4e48-a230-2d41a036a065@redhat.com/

Patch 1 fixes SIOCGPPPCSTATS. Besides the use-after-free, this ioctl
can call the stats function of the old compressor on the state of the
new one. The compressor and its state must be read as a pair, so a
separate mutex orders the stats read against compressor changes.

Patch 2 fixes SIOCGPPPSTATS with RCU. The old VJ state is freed after
a grace period, and the stats read runs under the RCU read lock. This
also covers the receive error path, which touches the VJ state under
rcu_read_lock_bh() only.

Neither patch adds a lock to the transmit or receive path. Both stats
races reproduce with KASAN within seconds on current mainline. With
the patches applied, neither shows up in 300 s.

Jiayi Zhang (2):
  ppp: serialize SIOCGPPPCSTATS with compressor changes
  ppp: free the old VJ state after an RCU grace period

 drivers/net/ppp/ppp_generic.c | 51 ++++++++++++++++++++++++-----------
 1 file changed, 36 insertions(+), 15 deletions(-)

-- 
2.53.0

