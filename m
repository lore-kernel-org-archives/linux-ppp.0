Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798027748;
	b=O2d/G3wwEmc4lStWYBS4f0dGwfOqLrtnE9NVaIGhKuFfRquHNtzgT4VRYpxAIb/bYgqQ
	 yjiXIkvrFwTe1Y1Ck+UZLZrgeHMJWBTi8xsTRjTGGgatehWQQRL7VCTRO/Wz7ruaODkNL
	 pXS0s/nc9UGIAcbAI3Jf2iL4ssw35Zj2Ntotf1Jd2W2pitsX+Ry87DJecr4HyOZf+81TP
	 6HIY/U/3KV5Yesa7DG1EckM09L0MQyYPOzFlXAp1jKEHqg/54EZ+yFs+891n+dfEE4MHk
	 E+JwKYYD0AseM81sEQJxUPi752/vTQylL9INhcA64ElxInVym5s8gRuRfac5QgT2eJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MUR945eKD0EIna0rQqa4Qs6kATYyct21iTCAmNDvU3k=;
	b=YVwgH6eZGUtE8flx5WQ6/C5Z6+phl/3bxkfcl89eHqQq+3HhVeNuxdFqGDGN4gAUErOm
	 aRT7Gw0GrwtDgoLjV0gO/gRo70hcOlebUCHbzjqKsQWbQrqRMtPbZX1nHj2xN5SCRoJ6l
	 2CkKxWpNiR/xfHw+2p0hsmlCNhoO4hqWz81HRyrlZ33uP5EfNrlEwgeRXmJNSRshq6xyT
	 18ErwD0AjTOWjP5BD8wgta3LkJ1LusqbPK7tdWZW14DwL/sf5syOR7WOjGUghtXs9iHDh
	 GClfSw2kA8o3z/ZF4Oe7WG6BZXaS5ChSAgEYQudVVqLZ2HfvXbf/H3tBOe7IqQ4cksA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvKzwvhL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36B9606A31F
	for <linux-ppp@vger.kernel.org>; Wed, 23 Dec 2026 12:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D36B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvKzwvhL
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so1359678a12.1
        for <linux-ppp@vger.kernel.org>; Wed, 23 Dec 2026 04:09:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798027747; cv=none;
        d=google.com; s=arc-20260327;
        b=G+F0Bd0G9+j4xsErj1isB4FVinWmPX8dcbQbg/E2W18YuNoedyHNT/RhzBNOe8oFL6
         Lnc21Fey3wIIeF7V63ksEqIat9Gm6mbC1Yuj0BZRYOiLa0noVrkgbUduotycaRqdw9FB
         zrI9aukQBDmxk+sp/WWDkiifd4Tf/WVfEQUY+LjyZdBJfjAOjMYjP7RE8jWVQPEXOiCC
         mVK2OR/WR+XfC/35sFKHGMai4ITUCfEVG82tOVgFLyjjBB+oEh6nzd7/a5Mi/IkHJDJR
         F3cQWB2QLLXFamjTgaXB539raoLfQIxe1HreuGcs9L/EoWOUQKIOF8h6DB/zP0IdGp5m
         OJzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MUR945eKD0EIna0rQqa4Qs6kATYyct21iTCAmNDvU3k=;
        fh=MnTZbMiK4ZLzJOhkzGyy1Z+M7G/BvgFyvbVy/UNQJTg=;
        b=stR6slWiZzZWRf9uvobm6LMc7/IXSUTNtK5MEWJVOq3E4MM7s1DyKd8O/4RguJIumW
         vSHv/d+uWYn8mQIXjzlUXeofZLWTpoffRqli3a8lLYyoDugK9HnEcOHCTT74H2/arSld
         RFkD89qAhUgIb/s1r/mCM5W2lMuHA9qbC+DMhwCRf8DLtQvog90shoW3NSmbQ+5i+7MT
         mHYpRPlGKzGnQDLN6ZiIK8MoPamVhYA3YBqNkiFTnGVhNgza+wCXvFvXZU+/sa9IQXET
         wpQvt9NsFCIFgA5u91iraOqs1MJ0D/Ss3np7g8IsBslg4VrSQteP2C3J4+2lRtJGoJ9G
         w39Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027747; x=1798632547; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MUR945eKD0EIna0rQqa4Qs6kATYyct21iTCAmNDvU3k=;
        b=EvKzwvhLfdjHwe1apU376CQ+ezsUoLJ4me+LazlvShRubhVbkvbEUaVgZwX4F85Bdy
         DKA1Fgha+7PPlV42UiuQIUqTaIAwqeeDxSfaPQbgHmqvFTSLVaxbg+fwZy8F3137iwHp
         ufm6QMkdVE7g80zWzHJ5hlTLK1e8q1+O4WmUycJS5ROV87tB6alGycE5ab3pw2PdE5ca
         k7/emSDtu7i8hOYoZQ3MxYDopVMtuT0Z+bDU0vv0fUfdWTNwFiJmy6zEmmJEvFwdTeiu
         keT90EWfW+b/GjIyGJnxpI3DLo4mdcPtxKbJSosSf3a/nS0hdecKi0UQzneV1cd0H5xr
         cSog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027747; x=1798632547;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MUR945eKD0EIna0rQqa4Qs6kATYyct21iTCAmNDvU3k=;
        b=R9e+9FMsOL46wo8HvbpJgNNbLey4VliMu1HEhPADDChGEOl7hLA8+BlVY/rTTrfdJ4
         gc//ABuE0fo3uXV1nPWlIEborkPwxUl2fu3CpQj+vZwkNJJJTsXSFo8Oc3+vhdW9CX08
         4DX/y2577zuz8Kbc4dklLjTMemU77fTO7faJfECSk7c8N/xYd2sJqvRcYD0Z7dLjvPHV
         7Dn+Htpnds8NR9Rx3JGY6+gFj++DCN08GYikITUOlCtvoThwnjj4n3qikbXK/47K5EWe
         YPDYi1Lro8t07+r/curbWlo8ZPnbmh97ayn3IB/kL36LPwhRNBzfWSSnv/NKBkb7uKag
         p4IA==
X-Forwarded-Encrypted: i=1; AL+hErGAKBFfGCxx8nPMJ7HlQPS+hAjjvd9XWuLNv9RdSPbcmdGHBBPn4J77VYPDMf4GJP7lvJdXIekeuSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE58qijcKM2IijrnbxHFHCtQoqMyXfdw0AOlCqkvDYDWA4uhP/+
	fBhFy3pu3E+dMl6URfW5ocNxMg4i58dHGVxqo+P9KMH+maN1ai5UlhtwNlSn7wKxw9q5Ol4dfnr
	eSmHg+m7fGuERMlwfkBPdufEMy7FAtYM=
X-Gm-Gg: AZFdTZcfnxs1t9fuSr1UKQQxwfHDfeOAyQ+Gz++NJpXGYZwASPZqeyq8fM7ILqiLa5o
	zxLPYYOI4v97jHdNCKaIk1KppkFtNkn2rePA921Og+feDlX7uLZjj2poXvxaa8x4jy728jRDshn
	nrLD3GyZ7Qq/qZ9ZLlcezj2mIJ97vO57rvpMA9Wee7XG5n8TxUfJHTD2UAcB6F4bg3MgsPC39Z4
	jizd4gUG2HAzk94C/kXAwMG2bmQNEXBUdS4ImbwO0nuydIwrFn0jBXNwvAihcOFZkMi+O2qN8up
	XPXGW2SWPEAzcmbV+gN4qFTb3gvdV/5DxUNQbxlZt0zWwyrrqh7j2jRkD4udR7RAjn36+7ZE2LN
	AfKsZCJo1kdYD7kfYJRM6ixmFsth5ubASLvCCWbKb+2aq6CHpH5s3td0mSBVGJDT46+v3B3FdRi
	M2NK+jfiABjFUXMflWGFpCs6H7QFZ6dOO1qDkLVuY=
X-Received: by 2002:a17:90b:3c49:b0:3bb:f5c6:24e1 with SMTP id
 98e67ed59e1d1-3bbf5c6251fmr588467a91.8.1798027747133; Wed, 23 Dec 2026
 04:09:07 -0800 (PST)
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223085511.72263-1-soovwv@gmail.com> <77985c5d-e6af-45c0-bf49-b485b2dfe90f@linux.dev>
In-Reply-To: <77985c5d-e6af-45c0-bf49-b485b2dfe90f@linux.dev>
From: soovwv <soovwv@gmail.com>
Date: Wed, 23 Dec 2026 21:08:56 +0900
X-Gm-Features: Aa3M54rVypeU50nCt28ZHT6Xg0SnmF5WuWtD0My1XKSEP46ZEbVZ4jA1bcviBN0
Message-ID: <CAHt6fQP_=JfxgY6Q7teuLkPkmBCLfaF_6Rq4yXTqSsyrUMpqPw@mail.gmail.com>
Subject: Re: [PATCH net] pptp: make the call id table per network namespace
To: Qingfang Deng <qingfang.deng@linux.dev>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, linux-ppp@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Qingfang,

Thank you for the review and the suggestion.

> Instead of allocating a full 64K pppox_sock array, why not use a smaller
> hash table, like PPPoE does?

I agree the full array should go. I tried your suggestion with a
256-bucket hash table per namespace, and it also fixes the bug. One
difference from PPPoE is that PPTP also has to pick a free call id when
bind() is given 0, and in my tests that got much slower as the table
filled up.

I also tried a per-namespace xarray. Its speed stayed close to the
unpatched driver, and the change was smaller than with the hash table.
What do you think about using an xarray for v2? If you prefer the hash
table, I am happy to go with that.

> Please use your real name for your patch's author name and signed off:

I will do that in v2.

Best regards,
GeunSoo Son
