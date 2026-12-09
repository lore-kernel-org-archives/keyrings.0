Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811100;
	b=3cP9i6giwDncZpqKXWJ2qWFNrIBb6C+vowu9VgvY2RdpoL5rd4jOwpZ9N9UMCajA7jGU
	 9V/ZFTnOzbIFkVwCvq/mwaUkM9Xa+emygQAT+rLQrYRSafG5VTUQJrXvRwN02Mn2bfmdB
	 K8EUs8ykvXRiqrlZing5IGlkM6fqnl/FurtAJ8vwflIfIbk3XgJFvtxbgkz4tU725c2Jr
	 dccX37iFKUfILZHYv4M/GsbI7dyV7Pn8YYijzIH84kx2ISoWMvnBlX/l15AXrfluT/onp
	 Tii+ne6rWkw/lcf1SXQEUSxYxHxlVHrdNTbTFW8Vz4Xa9fqaWrQH+TBiYe3S0xytcOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811100;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=bqEzND7NSPyMEY/t2q6H+ILPNkaaoD3xsOErFjvv/PGz4BBqQHAmp8YDm0Wy5CHqvPYw
	 UcVI+3JhAYB6PfXLmeH5ZUbFTKtq15mDPlyfchUTnmEo5r8s+n8XjPOOdjOppY9L/Ueqh
	 iT4ZtwaWN1JgG3Dd84eqNmnbjFW3Fj6OGhQCFAsEwp+EknghH/6XCq1lEzC6uFrMASCyg
	 plrisGeArh32a+bHx3LSWMMqPI63ayvsMLYL1FIxUFFUBSps2otapv+nkcXOj2zpr/yAP
	 GCbYU+NzLxvaGlLgVDQEg2QlHZtSGbe53SIr3oM/dYUL1EFom8rUOqS97SCgPsOd/og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=OMDnEA+i;
	arc=none smtp.remote-ip=54.240.8.200
Received: from a8-200.smtp-out.amazonses.com (a8-200.smtp-out.amazonses.com [54.240.8.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8F1606A32F
	for <keyrings@vger.kernel.org>; Wed,  9 Dec 2026 10:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8F1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=OMDnEA+i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796811099;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=pnIRHoOXnX6S5HttxiJ93f/OVTK2/AQrZOttLVbrpek=;
	b=OMDnEA+iclgiXOrzRpwxa4WYw3Sf/2kJNgIsuDWi1YO0abCtGkGC2KtmI1hWdSR5
	zFJP8ebd0htvWsqa3DzIU1SHPNga3KUQGNGAb7VsbjeHc+Rq6XvTQYrymD/rdJ/aEgY
	1zRnoW44dZ/nwVDf9SN2awipuB3pDY18TIdEZgKk=
From: Customer Billing <support@mslogicmx.net>
To: keyrings@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8C?=
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a498b05-83445add-3c61-4a2e-8de9-50f1dc04b372-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:11:38 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.200

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8B
