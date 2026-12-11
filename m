Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979075;
	b=z9i9PC1S2RAREjaKPVjerWX/7wxQCAsnfi7wVP4tjP8un0OyaVT2hO5h+NECesZrLHfD
	 HAopE1BqolynhVrXO/2pBJCJ3ndxThtYCfjMSdmKEQeSIJWoHT27lsiQ6tXsK/4EUWhkX
	 UCdqc56YfXYenJJviqnpKw4a2O9Hg/FNQA5Yp1ZYkUDnS+G0uvltjA/wZHHyqc9vYyyP6
	 IzvmIGh53IvsNk2iyIJ1PjSR4PUnrLgnI7VZxTYceRUc2SQs4F6eyT1sMpzbv3txa+HZj
	 zriEMbdMug5ecXPMrCyH9d6RrSarylzdGho9q+l22ljBVhKv8RmfiFMjD4NNDzuA+BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979075;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=WgR2GtYs56vvra2wKzzMqjIfDzz5Sb7acZl4I5nFapE=;
	b=oryKp3qxkxYYLwWiJtsZYIU6AS5uWIJu9u56GVcerUNxhlWWO8Re0+lE7y0Sal8yN+z6
	 gQkWP9aPXbW8+F/HFPDlJ2wUxmxlX2TY2MT49GYhfnp8YMl8t7Lntktyl20BAY3QLsaqr
	 L10Oi8PFLlpIsqZLHlKEUrUxG2/fx0LvHkIgcHBxUq2buZE6MHXlEU0VDQokIYX2VzLK2
	 0Mca6IzDigwhl9V7IIYCL86UptBIVLTJz9JH5MhzJ+bOaBQmW5jDtPwUNEUbH3gpr/edW
	 MZbjEqN/7SzIbgk+De5SJwkN5MH+f8Ihg6ixQJ8NwBJnQsH6OW514xtQFtyA2ssoGHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=sTuDa1Yt;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=RbsLEoPV;
	arc=none smtp.remote-ip=23.251.234.100
Received: from e234-100.smtp-out.ap-northeast-1.amazonses.com (e234-100.smtp-out.ap-northeast-1.amazonses.com [23.251.234.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 886C9606A698
	for <linux-ppp@vger.kernel.org>; Fri, 11 Dec 2026 08:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 886C9606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=sTuDa1Yt;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=RbsLEoPV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796979073;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=WgR2GtYs56vvra2wKzzMqjIfDzz5Sb7acZl4I5nFapE=;
	b=sTuDa1YtguDnBjj+KOtoF8YNBgKbRr+Avqm1eOQdslDsntB3Uz7VllLsQXhQQ0Nt
	1EK4g5L6iBGTyCEBsy7UkpQvREZM14/p9JeHdX0unL4WwdiDB0+efW8LuKJRmp9ycBw
	DL4m0DqyoX6oM0nEhgI4GFn8XnrcJ96Wq3/dSco4TP8QJssOxf/gb8YvFICgceivIsT
	p+VdjgEoo52m/OV5dA1AG+ZzEyhiSG6DfIizou9UNL6B9aVfgpxV5mA+y1WJawMFauJ
	sJMErt18K6f4d2mqB/Jtv4QP4dJxAF4kwHVw4kYv4ncDhM4oKKxcLZWJwqbBweSqXYk
	0vGtzvcYMw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796979073;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=WgR2GtYs56vvra2wKzzMqjIfDzz5Sb7acZl4I5nFapE=;
	b=RbsLEoPVh5b71TWDOQzhsvxnX/5h8IKFyV7IALh8k6SnhyelDCktYzgzzJGeG/NV
	dsUopZLl7hsidmJc+BablaE3Tid+hStspqCA6GaYjGWeh3lCqeyO8XHQHbhpOj6ihtX
	p73sVJZZZdDWoPiier4c9lfFQ0JKEjk9SOVn353w=
From: Customer Care <care@chinamailservice.com>
To: linux-ppp@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8C?=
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
Message-ID: <010601a2644ca130-0c91c040-a5cf-4252-b712-889da518c8e2-000000@ap-northeast-1.amazonses.com>
Date: Fri, 11 Dec 2026 08:51:13 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-23.251.234.100

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-account-notice-4daf.s3.us-east-2.amazonaws.com/account/su=
spension.html
=E2=80=8B=E2=80=8C
