Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038228;
	b=uMzvOUx595At8a7BInai33fFmWmi9M337TVPcfgDI2qSm8CqQIwn3jmCZ7SRrFaSv/5M
	 s1rG9qed4MiCCZLbIiryDMgZAUTNzvOXuBQHk4mXaOxjTKL3y/N1mf26c+PspWKkHZ3GD
	 f4lDjOxc3aYExuaKFD7umOLyzndXvHCouIGooclTMgprUU9cyw1VyrDwEhrYuOCBfbhkY
	 ewumdYWYtCehNkyvBQQ0gILD44yzbZVa8PpHdFc/3dUuRbiYoygJlMdddc6K1h0gUemvM
	 UmfXzMol9YXQUhvg84eIv4H3o4+KiuvhIGaicGN6d+LpTfowEbRQxyhTP26SpFv1N+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038228;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=Lys11dKRxNoBuN60mtWtpnysm/mUU1EhbUK6d8dxUVw=;
	b=Re6fTrt0EtAaa7whP+SFknxyK+P1J+AEQYSsT5M/kNMb6mijWQWwBPewhGRKzs8Vr8LY
	 Tt4HX2k+h1pavxlugpAS1rR8VW5IsxJhWHNxH7gB/OFVDmmB5/AmvEhdLSeR9vkBvbSSs
	 0uHr1LSTRYNU1BoeYUotAuZi6OmXvEKP4AF4FcpYO0JQ8jh5pZj3HV5oFCriK33LwkzGv
	 1n6XSlG9IhsEXaHuP+y/egjd6SwqlFV3i/sZqe4EncakLXd0vpHtZcB77EjrIFIkLRxoH
	 3rorYVcLEKQ57tjTQ469xXkaGYubo43elawDiVBJWO65vdOv8bJMLxmBDZy4szjBmiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=buaa.edu.cn;
	spf=pass smtp.mailfrom=buaa.edu.cn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0280606A31A;
	Wed, 23 Dec 2026 15:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0280606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=buaa.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=buaa.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=buaa.edu.cn; s=buaa; h=Received:Date:From:To:Cc:Subject:
	In-Reply-To:References:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID; bh=IiwZXh/VEHxv9GTHje2xRC15qFHQXAUsO+SG
	0ZKI5Kc=; b=EQYHbPs4OfFEVKVtqYcldqdwMgnna0DWaG9QrYj7eeBfmhqHtxdP
	qPi+ZwuZDXAMWlNHzvv85yvElJilPEc2Wg2yoTE2YTIMJ57jXETjZj3uf7Y7iauS
	I7CNG9txzIIhh4FVE/FrpsUHBYSnc7ywuzm+tihwSAOqaOiYVULr5Ms=
Received: from linwb$buaa.edu.cn ( [10.134.99.1] ) by
 ajax-webmail-coremail-app1 (Coremail) ; Wed, 23 Dec 2026 23:03:36 +0800
 (GMT+08:00)
Date: Wed, 23 Dec 2026 23:03:36 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Weibin Lin" <linwb@buaa.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: "Andrew Lunn" <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	"Eric Dumazet" <edumazet@kernel.org>,
	"Jakub Kicinski" <kuba@kernel.org>,
	"Paolo Abeni" <pabeni@redhat.com>,
	"Qingfang Deng" <qingfang.deng@linux.dev>, linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: Re: [PATCH net 0/2] ppp: fix PPPIOCSMRU OOB write and
 SIOCGPPPCSTATS UAF
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT5 build
 20240305(0ac2fdd1) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-63b7ebb9-fa87-40c1-9aec-818ec5a006d9-buaa.edu.cn
In-Reply-To: <179803713463.3287.7141565944321986515@kernel.org>
References: <20261223143831.1180197-1-linwb@buaa.edu.cn>
 <179803713463.3287.7141565944321986515@kernel.org>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <aa54718.4b38.1a2a36ddd8a.Coremail.linwb@buaa.edu.cn>
X-Coremail-Locale: en_US
X-CM-TRANSID:OCz+CgA3xcnI4itrJ3EZAA--.9618W
X-CM-SenderInfo: l2esjiatqriqpexdthxhgxhubq/1tbiAQIKCGdDD9Oz3AABsX
X-Coremail-Antispam: 1Ur529EdanIXcx71UUUUU7IcSsGvfJ3iIAIbVAYjsxI4VWxJw
	CS07vEb4IE77IF4wCS07vE1I0E4x80FVAKz4kxMIAIbVAFxVCaYxvI4VCIwcAKzIAtYxBI
	daVFxhVjvjDU=

SGksCgpCb3RoIGlzc3VlcyB3ZXJlIGRpc2NvdmVyZWQgZHVyaW5nIG15IHJlc2VhcmNoIG9uIExM
TS1iYXNlZCB2dWxuZXJhYmlsaXR5CmRldGVjdGlvbi4gQWZ0ZXIgdGhlIGluaXRpYWwgZmluZGlu
Z3MgaW4gZHJpdmVycy9uZXQvcHBwLywgSSBtYW51YWxseQpyZXZpZXdlZCB0aGUgY29kZSBwYXRo
cyBhbmQgZHluYW1pY2FsbHkgcmVwcm9kdWNlZCBib3RoIGJ1Z3MgdXNpbmcKc3RhbmRhbG9uZSBD
IHJlcHJvZHVjZXJzIG9uIG5ldC9tYWluIChjN2U5NDU2ZjU0ZTApIGluIFFFTVUvS1ZNIHdpdGgK
S0FTQU4sIGxvY2tkZXAsIGFuZCBERUJVR19BVE9NSUNfU0xFRVAgZW5hYmxlZC4KCkJvdGggZml4
ZXMgd2VyZSBidWlsdCB3YXJuaW5nLWZyZWUgYW5kIHZlcmlmaWVkIGFnYWluc3QgdGhlIHJlcHJv
ZHVjZXJzCmJlZm9yZSBhbmQgYWZ0ZXIgYXBwbHlpbmcgdGhlIHBhdGNoZXMuCgpJZiBhIHYyIGlz
IG5lZWRlZCBmb3IgYW55IHJldmlldyBmZWVkYmFjaywgSSB3aWxsIGluY2x1ZGUgdGhpcwppbmZv
cm1hdGlvbiBpbiB0aGUgY292ZXIgbGV0dGVyIGFuZCBjb21taXQgbWVzc2FnZXMuCgpUaGFua3Ms
CldlaWJpbgoKCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlcy0tLS0tCj4gRnJvbTogbmV0ZGV2LWJv
dCtzaW5mb0BrZXJuZWwub3JnCj4gU2VuZCB0aW1lOldlZG5lc2RheSwgMTIvMjMvMjAyNiAyMjo0
NTozNAo+IFRvOiAiV2VpYmluIExpbiIgPGxpbndiQGJ1YWEuZWR1LmNuPgo+IENjOiAiQW5kcmV3
IEx1bm4iIDxhbmRyZXcrbmV0ZGV2QGx1bm4uY2g+LCAiRGF2aWQgUyAuIE1pbGxlciIgPGRhdmVt
QGRhdmVtbG9mdC5uZXQ+LCAiRXJpYyBEdW1hemV0IiA8ZWR1bWF6ZXRAa2VybmVsLm9yZz4sICJK
YWt1YiBLaWNpbnNraSIgPGt1YmFAa2VybmVsLm9yZz4sICJQYW9sbyBBYmVuaSIgPHBhYmVuaUBy
ZWRoYXQuY29tPiwgIlFpbmdmYW5nIERlbmciIDxxaW5nZmFuZy5kZW5nQGxpbnV4LmRldj4sIGxp
bnV4LXBwcEB2Z2VyLmtlcm5lbC5vcmcsIG5ldGRldkB2Z2VyLmtlcm5lbC5vcmcKPiBTdWJqZWN0
OiBSZTogW1BBVENIIG5ldCAwLzJdIHBwcDogZml4IFBQUElPQ1NNUlUgT09CIHdyaXRlIGFuZCBT
SU9DR1BQUENTVEFUUyBVQUYKPiAKPiBIaSEKPiAKPiBUaGlzIGlzIGFuIGF1dG9tYXRlZCBtZXNz
YWdlLiBUaGlzIHNlcmllcyBsb29rcyBsaWtlIGEgZml4LCBidXQgaXRzCj4gY29tbWl0IG1lc3Nh
Z2VzIHNlZW0gdG8gYmUgbWlzc2luZyBzb21lIGluZm9ybWF0aW9uOgo+IAo+ICAtIEhvdyB0aGUg
aXNzdWUgd2FzIGRpc2NvdmVyZWQsIGUuZy4gaGl0IGluIHByb2R1Y3Rpb24sIGhpdCBkdXJpbmcK
PiAgICBkZXZlbG9wbWVudCwgc3l6Ym90IHJlcG9ydCwgbWFudWFsIGNvZGUgaW5zcGVjdGlvbiwg
TExNIG9yIHN0YXRpYwo+ICAgIGFuYWx5c2lzIHRvb2wgc2Nhbi4KPiAKPiBQbGVhc2UgZG8gbm90
IHJlcG9zdCB0aGUgc2VyaWVzIGp1c3QgdG8gYWRkcmVzcyB0aGUgYWJvdmUuIEluc3RlYWQsCj4g
cmVwbHkgdG8gdGhpcyBlbWFpbCB3aXRoIHRoZSBtaXNzaW5nIGluZm9ybWF0aW9uLCBzbyB0aGF0
IHJldmlld2Vycwo+IGNhbiB0YWtlIGl0IGludG8gYWNjb3VudC4KPiAKPiAqSU1QT1JUQU5UKjog
SWYgeW91IGRvIHJlcG9zdCAoZm9yIG90aGVyIHJlYXNvbnMpIC0gcGxlYXNlIGluY2x1ZGUKPiB0
aGUgcmVsZXZhbnQgaW5mbyBpbiB0aGUgY292ZXIgbGV0dGVyIG9yIGNvbW1pdCBtZXNzYWdlcy4K
PiAtLSAKPiBUaGUgZXZhbHVhdGlvbiBpcyBkb25lIGJ5IGFuIExMTSBzbyBpdCBtYXkgYmUgd3Jv
bmcsIGlmIHlvdSB0aGluawo+IHRoYXQgaXMgdGhlIGNhc2UgcGxlYXNlIHJlcGx5IGFuZCBleHBs
YWluLgo=
