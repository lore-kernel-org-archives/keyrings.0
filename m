Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894983;
	b=fG5JychynI+CLLUiUX9qzAzAi+hO84rjE22+8HHCzM4gFV0B70RgwRd7uo9JeN/QnZq+
	 AUXCX1xRjWSojmAqOS9QvhCexqS0wThpUToTE/Of9QZ3GyHBjg5BOlcrSIZGcxo50R25i
	 MfyABunmsPc43nsItS1S2tfl8fYU2625c3bjnsRL85YcAe2OJ7oUJ+Mhdc9foR72Q5mMZ
	 8Z4tBi9jgtSVX6cOoFqxoXXjlt59+VD7WCwiESbZTCmMtTb8fkoKmsvv9jHoq48sDVcXc
	 t7SuBmfY2J+WKDkbgULJp7/11rMLilDPJB2vKBFLp2jty8Dv3oujlNKchcrqCE36M9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894983;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=LFUp8KI60ss+VEwn7XmPPijexwXvbpUGPlzNVgjdBNE=;
	b=gzmeJaekwINBuSd0aTdl9q8OGpFbWtnjS9AIK8onBfUuk2JMsC4B4g2W5LD0XV153F2p
	 ujgUky+oMt3eRBg07631ENivb5earjs1yjJZhWk26/25VUFJ9ZXwBKFVSPXWbXNXXOUh9
	 b0eCOnJq3zGadx5XPowoSlfVIZRo27BxXhFHOMQ8HaWddC5UlqfRdxyT7XX5vwJ2PXkQB
	 5OH1mGRkgYZO2qrBZe5jmpXBPhKtj3ZT54BBCcu9FL+4WMqs7O7dfTteTMylQLKhZYhXn
	 w1/9tINoYc1EcjaTei2mzEBbCav/FT7dBTxEY4sQi04kS2CB7189YW/cgJTS3Y2iYJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=qMQ8hnkS;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=BtiVVGHk;
	arc=none smtp.remote-ip=23.251.234.4
Received: from e234-4.smtp-out.ap-northeast-1.amazonses.com (e234-4.smtp-out.ap-northeast-1.amazonses.com [23.251.234.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1E0606A32E
	for <keyrings@vger.kernel.org>; Thu, 10 Dec 2026 09:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1E0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=qMQ8hnkS;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=BtiVVGHk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796894982;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=LFUp8KI60ss+VEwn7XmPPijexwXvbpUGPlzNVgjdBNE=;
	b=qMQ8hnkSbmfAK/1QIfymhf72VyItW51szaMjUwoVKF11vUutySY7lLEaQu5Lrabu
	H0pgjmA5uNJBqb16QPeJvt1h0R9liOwXa5Dw1TPe87nfDrwbv35G8HZWgNGaX51d6uc
	Td7dEuTsj6JW/doYpdf5MjjUNA/ygrAbP6J/XYyc7qtqFqFRxEJTD2sfcnxZ7Gc9llg
	/uouZ/5X5REmM8D7WXZ9yWW3aTGF2CJkeB1Y4Bnhh4/SL3qMW541nVYEjf37QL4v/DD
	P0gbXVkFE4QQOYhzz5eYvDiYomhRAdBmeRVOvGy2C5Ip7T1A/gN4KwC2sc6cRBwTK/p
	QKEZVCALcg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796894982;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=LFUp8KI60ss+VEwn7XmPPijexwXvbpUGPlzNVgjdBNE=;
	b=BtiVVGHkjhGm1epMRv3XVKIsAVqu0m7ZaXuzxZrdNuXNAVZqBD31u4XvqFnIUmwA
	AjiyLl+0U/t1kvUTAeT041KXGBr2ZXj8rS+ELW30QAtmlpaiZWiS2Pf1YFtlEyrx8t5
	Woiexc7uN2/M4LlRapkOvo7lo62cFeP8QILzblpE=
From: Customer Care <care@chinamailservice.com>
To: keyrings@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8B?=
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
Message-ID: <010601a25f497f8b-a2e21604-4611-4ca2-8097-3c900eea1f80-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:29:42 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.4

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8C
