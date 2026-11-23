Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795443042;
	b=biMo6KZpX1XTBnyoKybkl3lt93OWC/Zp8x/Vky9rKMCZTs/9h0+QA3HNHEu0EwrVJjwo
	 Z4XammSRuuFi2FDnpdpbjE2uDAX+RO/HHNXFQX7Ilni4s4+BYFBNH6cH4lnOCMQMgMLFB
	 IgEOIIBQb5C9qfNF6ThOfBhCt7G/yWzhRhu4z0nAbHTi1b9YHWQMNiGDa7vddXO9yG+nP
	 O7TatsYGPza8v9WdQG2ICVTxfk7MUle5gae5Ii2pNjr3dQSOdOp4QdOz7ZVJ0O88Qv0is
	 wsV+5qNqSkzUEJRXjgfEX1UusJzMWsOG2d8L/y8znsthRpmD1qsGIAuNo1fBGesc3QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795443042;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d1AIvaF+IpG23jdKP21kq1wT2/x6/exBEcH0NfLvcbg=;
	b=TNthZEa0FrL5wFobvdpN+4sWMebujgkRAdjjTB6xM/28GQqypqo0z0yDPnSo/efXDXmi
	 zbRxodnvlnqOEmTetE5g1Par5fLisp1XNGQNZZQZ/GQ3vj98WWTcyCS++U0F7qNJdiWGa
	 rfSAtysekkbHnBS24Tx8V9/adpuJZ+RHsCwcOZsQY4WTQo5+nDFETrX4GfpFd+enSBm9T
	 GQPvgw4fNm4r9aT7iwQEtuV1bgQAqCohqXV5Cmi8zDtWe6Cb6hfDkkr2Uwq1JCS/ewPpw
	 fW+I1P5G+Kv8rbfnI14J7KtyJI51yM0EAfqK+WynkCBP+YfemJLtnETN0HY+mcL9CMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UOAZzI6f;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HS8Zw2vZ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541F4606A31E
	for <linux-ppp@vger.kernel.org>; Mon, 23 Nov 2026 14:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 541F4606A31E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UOAZzI6f;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HS8Zw2vZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1795443041;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=d1AIvaF+IpG23jdKP21kq1wT2/x6/exBEcH0NfLvcbg=;
	b=UOAZzI6f4ouMYpqmsR9B6iczkGyCAOKoXOgRN0PkUcFFK6VY0Zkf5epR42NhSFdljcZ0NS
	sq/fjR4LzGVZspphQS6Uayx/MDoHNk16mriAvviAnwAeuw/xzH67mc9Q8g8JhmJ1YNHehY
	nvLfKdvTk9PVgXrPD8k5t5BD2SUEo8k=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-609-9nPDlHNKMpSE_FJYJ8DpHg-1; Mon, 23 Nov 2026 14:10:38 +0000
X-MC-Unique: 9nPDlHNKMpSE_FJYJ8DpHg-1
X-Mimecast-MFC-AGG-ID: 9nPDlHNKMpSE_FJYJ8DpHg_1795443037
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4ad3d35e899so27281515e9.1
        for <linux-ppp@vger.kernel.org>; Mon, 23 Nov 2026 06:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1795443037; x=1796047837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d1AIvaF+IpG23jdKP21kq1wT2/x6/exBEcH0NfLvcbg=;
        b=HS8Zw2vZXfRc5pFzephO2HuWpukeODdUPJWODFDzfTzL1EPdjohlBLWUS0rNDp2W3a
         nRjseF5wUM4SA6L6JJlbCMTT73Iff6mg37WzyFIFM2I7IS8FBJQm0QWv2nTFK69oAnzv
         nqF2dULsnlZHybk80icp6Ocle6YhYwvm5sgptB0Dm+2piFGDF0eAi3FMZHvsrj2IEQIq
         TDssYGhFKvPZpQTr6Co9sbqGe0pY7mQPqFGmC2Mx7y2nqSLPs2e5lVG2UKbP+6tXCboq
         usbJX5nI7eSUpDMWD5gEA+5UililtpM2WQ6H+VhOZ7UwzCkVvZJZeUMcvHkB3c9i6I7E
         vjYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795443037; x=1796047837;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d1AIvaF+IpG23jdKP21kq1wT2/x6/exBEcH0NfLvcbg=;
        b=KQNYWHVO7oxfQDvkPjrGkIK1gM6tqeYxXLb38qT2GsKT0tumd26kt5nIcKcRvsT+3b
         UXYnRsUPj3u+V1/kKXif7bU0/QJ67zug6DdT95uMgjuWmKVJ6oAyDpveYLJxw/MrNmZb
         zm7bcvZLc/oB02fCZgA55171N28Ks26u22hApfjBlPWX3bi0TTxIbXlGl8HuPAuj/zCb
         CUL721ISdtCMWtkIHjT+uDDJVNqFImLC4vOXJ2c4cndGLFfD9y7EcgoOGR/wSSQUJlMd
         siP1c1Kac+KoV1ZioU6/Y0JzLla6ONaEDxYC7NMkAAXjjcDeX5znGn1aMXPbW1iLezvg
         HjRw==
X-Forwarded-Encrypted: i=1; AL+hErEpbCzreMpkEoDTKGOYgFhqDaTFt2nltNTE1wsdsG+ABFHhWbbqKRaqCftoGPUlfrCd9IrhP4PpvuU=@vger.kernel.org
X-Gm-Message-State: APuU4Z++YHM0+gNtrMAHRqZzLJNjuEgG/lZZt5+kntytMPMR3/SjjAbQ
	XfzYYy2lJnWW/7vEyYPSWvTjEQ7LBkIiyC2NOLnnTN9sAJ8IDAuwjdNCyPDmhvSk5HHg8VDWsid
	YuI8ww1gxMKiEye7q4tqIZQvO/MYkamsoute7u0achA+aXl7cIHMvYXtK6baqyQ==
X-Gm-Gg: AZFdTZfPzTwum72aJ15h/8NEBp03PFPpTKqH/0RxCN+P4qg3Bnk8YF+/TiW5a/Abh56
	WubRBgG8OiKqjvKbJuPWBPS6FEhLh12AZM7BSlE6WSpfP38ZnT5+nWKA1X11IgiygKaicro6+lg
	dI+ENOPrxloHO2u0tuwDUxKN8AGuhpOaLJ4YFHvogDaWvK/5EjHBR2CibwJb2RrOTUuJ5B80GaO
	z2B5qMtdhmThoac5IKmQeqPQBu3hSvXGgbGJ7Jdb7+LsXHH75lnp5KivaKMjRfQr25ppsgRZ5Vc
	bYNCjvsTHv0zXO1+erXNlWV3bc5DQoUgjzNwT7q6zcFy3bv3ECBhjpDBNilPr4ptGItEQQrEYsy
	fFm4UkCwl0g+e5Z2rJvB77GHX13mOPcfuTzCfcc1EFrISAMjXvlrHHzmd3ECbc0L9yZRwpfFYqJ
	hf+TT6EmzDeAnoB5H+xcXYCroQC7fRLvisuoKx/ekO/NVt
X-Received: by 2002:a05:600c:828e:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bb8878702emr257260805e9.0.1795443037480;
        Mon, 23 Nov 2026 06:10:37 -0800 (PST)
X-Received: by 2002:a05:600c:828e:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bb8878702emr257260265e9.0.1795443037023;
        Mon, 23 Nov 2026 06:10:37 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c43563esm23666814f8f.57.2026.11.23.06.10.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 23 Nov 2026 06:10:36 -0800 (PST)
Message-ID: <2f7e6a9d-1d8a-4d8f-985c-b25149c62072@redhat.com>
Date: Mon, 23 Nov 2026 15:10:35 +0100
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] ppp: serialize channel connect with unregister
To: netdev-bot+sashiko@kernel.org, 26031212468@stu.xidian.edu.cn
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, linux-ppp@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+6b18da3ef22e33061add@syzkaller.appspotmail.com,
 qingfang.deng@linux.dev, 25031212117@stu.xidian.edu.cn, byu@xidian.edu.cn
References: <20261116122750.23294-1-26031212468@stu.xidian.edu.cn>
 <179505889320.3136.16828129332871650938@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179505889320.3136.16828129332871650938@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/19/26 04:28, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 (1) · Medium: 0 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] ppp: race between PPPIOCDISCONN and ppp_unregister_channel()

While the above is arguably pre-existing, I think it should be addressed
in the same patch.

/P

