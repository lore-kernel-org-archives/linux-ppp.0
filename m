Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811288;
	b=3Z/SVWbJKZr7RS7G/LUaAIZhNK3KyM/IH3aY1VhIpAROtc/euC9u87sHzJcsfaJm1fCp
	 HoMX0/HFuQ5nZz82jIqFBoozY+4wg7tASWs4hSUqz/Wm9N5P0uC39EVQTvv/FmbdQXIlP
	 IOvjZjXin10IawsTKJ0w6VSU3U8zM/Kn/z+qs4pS4KERqeI/Szt2Yiaxe7MGbAij7UTrE
	 ammbNOSEfAeAmJLvX7+mgMGbfpXTAwdliNWiY2D2n6AiuUXUip7aWYYFZBS4V1alI7Qca
	 L/1RiJI0oneYDHtnC9xMcwHk/49XEHTG9ME/tyllaX1ilHeuKi9EXIywTYXdg3dprWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811288;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=kuzOJUHaMxpIMO2aVaJmqoZP/Nfz3cZ/QCQhYmHZhOprLz0omm+jRSk8X+gQmekWhM16
	 eBfQ6phgFymH15C2pGty4cLfnNgj2ENJv2LA6cPNAS05JyCKTI6zboOXO6H3cNjoA12h4
	 9woaE1HdUR0VjxG5TIkXJrfNstVBpYma7J5pOMsjUcB2XD/nrXRpXYQQLLayfMmiGPXh3
	 goSzM31Ng1bxUpoS3JdCaLqDD0One3npoBcGdjPlagGazBT5FAQ1HwpoZdUEiJcKIHG3O
	 2SNc2VDceZuWEnFUsBLIITrokYRAmWfPSB2fUhPbytkT+UQ1BqSuMdbDncgV9RiNr7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Pns8Acfv;
	arc=none smtp.remote-ip=54.240.8.62
Received: from a8-62.smtp-out.amazonses.com (a8-62.smtp-out.amazonses.com [54.240.8.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362F4606A32D
	for <linux-ppp@vger.kernel.org>; Wed,  9 Dec 2026 10:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 362F4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=Pns8Acfv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796811287;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=Pns8Acfv/XUGGuAo1kwRJkL+Np6zEB0aPqvi2S4AnVGEt9cPCPYeCI/Oad3eWa2m
	fxrvPAaVzzWffNdbywgtN4h9FcHenR9P5gPhFsdxCPPXOSBMNAZGZ6OI5om4JEjvV3B
	MA3/y7QHmmAfM9vSx8Cs1rF0JULyJ5EhAgUPM0mI=
From: Customer Billing <support@mslogicmx.net>
To: linux-ppp@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8C?=
X-Mailing-List: linux-ppp@vger.kernel.org
List-Id: <linux-ppp.vger.kernel.org>
List-Post: <mailto:linux-ppp@vger.kernel.org>
List-Help: <mailto:linux-ppp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ppp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ppp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ppp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a4c6acd-5d8207aa-bcd9-498e-9d2d-d7860e251963-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:14:47 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.62

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8B
