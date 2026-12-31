Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798739193;
	b=pTSaFK+qQLMFNFyVg+lNztMCHYniZ/aDkZDzanSLII1y/VL8bYAj/bLb8nRgXhxjlfDu
	 0p9MA0is8a5RD4F86YeLs22ZjFJK8uU2pobXnqf1cxeBOkKHpN5l/5VbbQUPLatOvcVq9
	 MN5Tnr2QvpUFJLRik8autdfmNZMX3+q6YlM1sKzYHNBMundj8cn2BQ/mEh2a3EPV7RASc
	 6Yt3urleeWtjkLVTaVC7TzmoiFOVem9ptThsz7dPdHizie1hcao3BMMZxun0wEvhe90uv
	 B+7JfuECv1z2l7hYGPqaLLjrsnc7zl1g52d6pVTGKjfSDfoNsfTjXkamfUYs5KaZpwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O/Y+FHZ7jF/NELGRxfIzjnGnLQEsJ3jxLeXlYOk/C/E=;
	b=CTdKEClRGg8xKc4dsm18A70F66pQeBpj/58jAqYpUrReUHJjD2uSXfbKUZwQdo26Wmq+
	 IM2+MlC5lqgYXcIRT/GTluoqR4rUXTzJpWnkDGG2ECYNpM7jZOfQJcDLWQe/0IxByzg+W
	 t4lhJ+Y/Pj9HB7MryhY9rwlqZEsd9BiNpiWFp1lL/y1/mDQoPZ88c77a2EObRq7b8BhdS
	 cvF1KDjgJaQlIxaM2P4EgvhdrWHmDoYNcrNhQcO7UGt6h3RLN9UAJqnZMKDyH9K7LhRTx
	 ZYPJz0KRhL/9Up9RaYiDymg6lGGxkghpmQbZZ4tDeaOtlC3lGAtVxYA3L7dOln6oGYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jl3XhwEf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEB0606A684
	for <linux-ppp@vger.kernel.org>; Thu, 31 Dec 2026 17:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEB0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jl3XhwEf
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681e43fa1dbso3084597d50.1
        for <linux-ppp@vger.kernel.org>; Thu, 31 Dec 2026 09:46:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798739192; cv=none;
        d=google.com; s=arc-20260327;
        b=TNv7leSoBAjGo3eiLykblEjTBGmDNvLjaxTN1ZJjADdILfONwzbUAGNW8Hutzt7mJS
         Tj97l+6r3dwobYhnKwyiyl4B0Hj5OEqXVwbnQUvtl46XNXbzOIVPhIXS9lFoqp5OAy4F
         ccyeup+YdnZkuRGbPOiRs7MdoJ+pBeOU8JXU6tXAn9tVGnwvqK7AGjpNHFHfUY8fCGjp
         N8isEAaw+WnU1zOfUQj5VtZdBS/aomraUyjmDESEIXxCtDhlTFzIRupXN9+LiDbYj2wM
         eP77FJpGgb1mN/gZjWXdYxqO8Y3wTInAlOZa6lu+SuQH4cW2ztgLmnxsDTetI3tQIx8b
         yWBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O/Y+FHZ7jF/NELGRxfIzjnGnLQEsJ3jxLeXlYOk/C/E=;
        fh=CI2aU552u1ZJM4Jm98/dJRC6NdpIXFQwxND6epbBmVk=;
        b=qG1P7bS8SXI8iYNQTXPxdoguUMo/iwQLjcp7HlXanqdtL/wlWRccBvdmLLTlnTWwfV
         79NHTQs1RZNbCnhMAF1DqjGH81RUpxkk5PdPjZXpAaYtErckPr0wjOTcw4z9T50n4RHE
         owkP0bdegfhR7rwrw1JN2GFqYN+XYyMJW12odDsfgdKkc1Q/e54P2UhmckhO/rtIsmK0
         Rj1oKKfroFieRtesJqPWzX4AUQrci7jBpp/QfnOyWArUnt87ydQIO9U5MlzzqthfHmx4
         Z9MBJxBssBZWzSs0sL1SthM2oF3omFfVLEvqAuINETHe/xDUm3SXoTVtXq4bvlhsDJ8D
         EolA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739192; x=1799343992; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O/Y+FHZ7jF/NELGRxfIzjnGnLQEsJ3jxLeXlYOk/C/E=;
        b=jl3XhwEf3SD313cEZq/bGWy3yX/C6mSiB6jcQbRMlqkl2Pb67roDXEuJaGVxYrgzgz
         NS2AIjN8WpCU5G5uqqbrBvAkF318mkH6m9JSGC1U33NuW1vQPtYV+ab3zFakBPVOrCE/
         lBf0Yu/xBXNFYKJRLZpgkd42dTpgN62h93piT92m7GWm4/gH1bitVOppKJdAnmAcESu3
         +UpUXUik6euYxIhGKNFyOj7aOR2BxvGFT+yY5w8xhA8TKoR4OjF57GGIdsFhOdznVKwk
         v96PrfwqV3UGixlnK65uwU9JmTL1K7Z8plbF5+cloTTa3gCRqCFGKL03RYQUWUZilzJF
         FNfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739192; x=1799343992;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O/Y+FHZ7jF/NELGRxfIzjnGnLQEsJ3jxLeXlYOk/C/E=;
        b=hCrqPaU0i753q3+nd0pDwpFQE18JxGuYMvPSG4kg9b7FpXhBvWK7wS9O9f+FT6w/Vm
         nf47x5zwXqIhu1dJPR0mGmqSAEWRhWuuGokOPnGUcPVW5nW4NCn3kP89lUJLTaUrSACU
         bPgYnrFbf3P3ESp8BHJ7zug7QiSV7kffbfVCA+FVu7jTzOho3nLxtk95TweehmIwVB5z
         oOQiYcu5NSA2o42oT971U9ifXKcWDlO7Yyq6KVWILdLjxtIi2um3rGtd1a1cyMH6x5nY
         XwUB/PtAdYzuO71EhTCzti1pWUzWBWh7jhxaMeFslJN94mTNFEEe6MSDX73bkdVvAJPe
         MTgw==
X-Forwarded-Encrypted: i=1; AL+hErFHh3WBZVQXQx3Ch2g53QIBkwIk17JdOh7/ySQouHz/8NjEse2mTfX7vdxjsAholiZtzUJyLX1YmGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH28542IYwFjGfGG4fkCgM6VrFr6rL2zy4lNALwg9k2mjePHTQa
	uJq4nh+zTfKg//N0iPLteiVBPaUJnAUutJF+wH1HSI/EGykEP9g0OOLQhXvtkQjdRHYGmwPqR4i
	+mlBWZCbaASONdPfk21y6ie9JGHhhsa/0KUAoYZFV0A==
X-Gm-Gg: AZFdTZeKP1gf9hvAL35XQNnVRsYbkrwxdsR2eHq+OD0BUIspyNEUGLFShia1gj2qB/5
	f+j8Gifo2Y2YOYgvwJTH2Yv3duX9ft5rv/gtqhSH14TT9aKXWwfYNHQGqqp3SShyhs4FfPM9CyX
	gAsotI978sGghmVFixp7WX8RFJqBr8SVlU23LMv0P0DSbC2Rtg1NWRNvoEpQPrQ7Xz0OaYhuRPs
	VlgKBiQwci1V73AnRX9VTLS/Q6yqGJtM7174GamYhzSm5Vky0N3DkEaYbFuFtDwwSRHynlrZRfV
	nLPsaVRjMZEseq8yg+59leuPbQV9A3mS/ABoRJPhbDkj5uHBWSwaXhW/KBRs80rHoT3x68/TGy7
	Nh1zgI1BMELZk8qFh1Wv9pTwt0EGRPPunddZrFDOSqIQgTxLap1nncnI=
X-Received: by 2002:a05:690e:408d:b0:682:3a5:c301 with SMTP id
 956f58d0204a3-6820eb5db18mr7516383d50.86.1798739192093; Thu, 31 Dec 2026
 09:46:32 -0800 (PST)
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230-pptp-short-payload-v2-1-ryingp@gmail.com> <e7da0c26-9ec7-4e8f-aecd-27b08766059e@linux.dev>
In-Reply-To: <e7da0c26-9ec7-4e8f-aecd-27b08766059e@linux.dev>
From: "R. A. Yin" <ryingp@gmail.com>
Date: Thu, 31 Dec 2026 09:46:20 -0800
X-Gm-Features: Aa3M54rObQHn51si5kfjp1qWFBKtXC3qgDkuBREz86UfJV_G6A4iC5Jv7EK4H-g
Message-ID: <CAJZZNz2e=b=BzGUS=XFs5+2ZNJfM0K_CNZRiXzMN86zLfd=tsA@mail.gmail.com>
Subject: Re: [PATCH net v2] ppp: pptp: fix out-of-bounds read on short
 payload_len in pptp_rcv_core()
To: Qingfang Deng <qingfang.deng@linux.dev>
Cc: Paolo Abeni <pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>, 
	Eric Dumazet <edumazet@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Hui Peng <benquike@gmail.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	linux-ppp@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 8:48=E2=80=AFPM Qingfang Deng <qingfang.deng@linux.=
dev> wrote:
>
> Hi,
>
> On 2026/12/31 10:31, R. A. Yin wrote:
> > From: Hui Peng <benquike@gmail.com>
> >
> > payload_len is the payload size that the sender wrote in the packet.
> > pptp_rcv_core() pulls headersize + payload_len bytes into the linear
> > data, and then looks at the payload without checking that it is long
> > enough:
> >
> >   - If the sequence number is old, it reads payload[0] to payload[4], t=
o
> >     let LCP echo packets through.
> >   - If the packet is accepted, it reads payload[0] and payload[1], and
> >     removes them if they are the PPP address and control fields.
> >
> > If payload_len is smaller than that, the bytes were never pulled.  The
> > code then reads whatever is in the buffer after the linear data.
> >
> > The second case can also panic.  If the stale bytes look like the addre=
ss
> > and control fields, the code calls skb_pull(skb, 2).  The skb->len < 3
> > check before it does not help: skb->len also counts data in fragments,
> > while skb_pull() can only remove linear data and otherwise hits the BUG=
()
> > in __skb_pull().  This can be triggered from another machine:
> >
> >    kernel BUG at ./include/linux/skbuff.h:2840!
> >    RIP: 0010:skb_pull+0x32/0x40
> >    Call Trace:
> >     pptp_rcv_core
> >     __sk_receive_skb
> >     gre_rcv
> >     ip_protocol_deliver_rcu
> >
> > Do the first test only if payload_len is at least 5, and the second onl=
y
> > if it is at least 2.  The bytes are then known to be linear, both for
> > reading and for skb_pull().  A shorter payload cannot contain what the
> > tests look for.  Do not drop it, because a single byte can be a valid
> > frame with a compressed protocol field.
> >
> > Check payload_len and not skb->len, because only payload_len bytes of t=
he
> > payload are known to be linear.
> >
> > The panic was found by an AI code review (Claude), which also prepared
> > this version of the patch.  It was triggered on an unmodified v7.4
> > kernel, in User Mode Linux with a tap device and between QEMU machines
> > (e1000, e1000e, virtio-net and pcnet32; not on real hardware).  With th=
e
> > patch the reproducers no longer have any effect (checked with the tap
> > device, e1000 and e1000e), and 24 test packets (IP and LCP, with and
> > without ack, compressed protocol field, fragments, old sequence numbers=
)
> > are delivered to PPP exactly as before.  pptp.c is the same in v7.4 and=
 in
> > current mainline (f69035c81d74).  The selftests were not run; none of
> > them covers PPTP.
> >
> > Fixes: 00959ade36ac ("PPTP: PPP over IPv4 (Point-to-Point Tunneling Pro=
tocol)")
> > Cc: stable@vger.kernel.org
> > Assisted-by: LLM
> > Signed-off-by: Hui Peng <benquike@gmail.com>
> > [R. A. Yin: keep one-byte payloads, rewrite the changelog, test]
> > Signed-off-by: R. A. Yin <ryingp@gmail.com>
> > ---
> > v2:
> >    - do not drop one-byte payloads, a compressed protocol field alone i=
s a
> >      valid frame (Sashiko review of v1)
>
> This may be a pre-existing issue, not caused by your patch: Is PFC
> (Protocol Field Compression) or ACFC (Address-and-Control Field
> Compression) on PPTP tested on architectures with strict memory
> alignment requirements?
>
> Enabling either PFC or ACFC misaligns the outer IPv4 header on
> transmission. If MPPE is not enabled, it also misaligns the inner IPv4
> header on reception. Will it cause performance regressions or kernel
> panics on those architectures?
>
> Please rerun your tests on QEMU MIPS32r2, with
> /sys/kernel/debug/mips/unaligned_action set to 2.
>
> Best regards,
>
> Qingfang
>

Hi Qingfang,

Thanks for looking. Yes, you are right, and it is a pre-existing issue. I
had not tested PFC and ACFC with alignment in mind.

I tested v7.4 with and without this patch on QEMU Malta (24Kf, MIPS32r2,
big endian). For each case, 10 UDP packets go out through ppp0 without
MPPE and are fed back in through a tap device. These are the unaligned
accesses per packet, from unaligned_instructions in debugfs:

  PFC  ACFC   send   receive
   0    0       0       0
   1    0      24      26
   0    1      15      17
   1    1      24      26

The numbers are the same with and without the patch. With
unaligned_action set to 2, the register dumps are mostly from
ip_send_check() on send, and from ip_rcv_core(), ip_rcv_finish_core() and
udp_rcv() on receive. None are from pptp_rcv() or pptp_rcv_core().

There is no panic: MIPS emulates the accesses, and all packets arrive. So
on MIPS it costs performance. I did not measure how much, and I did not
test other architectures.

I also reran the tests for this patch on MIPS with unaligned_action set
to 2. The reproducer panics the unpatched kernel and has no effect on the
patched one, and the 24 test packets are delivered the same by both.

This patch only adds length checks in front of byte reads, so I would
keep it as it is and fix the alignment separately. Would you like to do
that, or should I?

The tests and this reply were prepared with the help of an AI (Claude).

Thanks,
R. A. Yin
