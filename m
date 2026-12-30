Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636922;
	b=4wBOu/L+hktqgdQEYTTHHWOMT6Q33ysLjNXj1cgIzzqFre3AnSbOfRpUOCTJ4p0j42yz
	 0GebaD4SQi+ho1LjodLWFBu5DzyBG6R1Iy8zqvvR/sQCpg8RmWhsjQpG7OlGsh/8Vhd/z
	 uAUYlXZpqJhkwIQ6RiNrIv5QHWcGwD+Rkom6nJY34S1MHXnxiKXZcoYi/V1zBXIb0bVSc
	 nTsIKh4ppoqqTpnAVKoPH108riIEu8Kux1h1mHQ6a/Jk0EI9aZ8XPFQa9HAQOPUw8s3HO
	 X18mDzXJAe7EmAU2PpYidtEkMCn1uFD3q43x3iaqWIUieidtkkC2IJnw90g5eRY+Erw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VDtVD2W4eDnRYawHY/6ZLSzZ82ikPV4LjUtHXzBtsxk=;
	b=X8cypw4/ZjuoPIhmaiZJAELS8+fG9r/swPXeFiXg1jiwsA34ZS0DV5933lJcEjIXJOpo
	 wZlUZvMKk3ls4/hbGTp5ZfYDznNT8TyeTuC+gV/Qf42SGPIH6gqz7AiLtrmo8Af4petEK
	 aKA4iaP/W4xVI7oUr41q1NDZzxRhZnEYIWYcEFUwcZxL3HN3m6v4u6DRkoefcbo6ZT36y
	 vMOl7fUkyVmCcrq7CvcaEyPQZDqq5iNXLxdYOr/4pShOSRYrTd568pTJZ32dRW4DwOLPU
	 e38t9zsqbI31VNM1Nh1dv6m1uiMQyDVtO6cWO10NtOlGA+Aleb9KP8rtc/fJ6Zxk5NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8ywN2hW;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9772E606A31F
	for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 13:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9772E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8ywN2hW
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso12987910eec.0
        for <keyrings@vger.kernel.org>; Wed, 30 Dec 2026 05:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636921; x=1799241721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDtVD2W4eDnRYawHY/6ZLSzZ82ikPV4LjUtHXzBtsxk=;
        b=I8ywN2hWXlA8jXh8NcRrMylURPhuwQedT8/eLvzfvQAFICS9YrMbD0rRK5RQz+Tk9m
         nYP+nKDt9/kZRjEojWM5Nde+wPVV5HwkVgl7fy9ieLEidIoPnlONXaAlgW5CTRQa2W20
         iTJrLOIMUjwr3sfMBKYlnK/dP5G/pd2x+xZyThVJpah8msUdSDFkvgpchNL3PlpyodhU
         37pwV8vePpCJtFU/l3auGdugGxqpSG9vQ4ypcGQaCZkoFy/2yeOYrEd3iYhkq/WJH8kR
         uiADKTfyRxOpsIzsc/fy2bWNLxk695kq/F4hiKx1kh1nzpvo2aMZJkIm8jdDsHacnD3g
         dUZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636921; x=1799241721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDtVD2W4eDnRYawHY/6ZLSzZ82ikPV4LjUtHXzBtsxk=;
        b=U3mq5EfGUptLbkCpT7H6WzlIqo68uyMNZVl8VP4SYz1fW9iTY/3b7F1NsUwDmp9+sv
         0xQvE2EyAghh4ba9qXPNHBmoWF6tfb5Do9Cvy5NHJo1KmYHEEi/YMoevwfo1nS/qra20
         jzzSh2OpFCGkCTJGHOnLE7Pw+OGszba+q6PawExVPLG+fY5YpVrjhAq6d76+vdXKUcax
         9rxEj2LDqzSeBOlGcckndQlo/71bYzshUhRSqv2/a1AQRJ+tFflcLSpeF268PkAdPZxA
         VQi6Izwgjst1OLvH7TY+HLPWEzTSW4FRZcZtsi1/cFhCVX0AFS97ztCkWkXlPWmqol48
         iZgA==
X-Forwarded-Encrypted: i=1; AL+hErHtDEvVenXVOpnWTnHgvTLVTFFBaYA+05fS2WSzSxjUc/PUKP53fdFJIv0o9+9MwsXKsozA7ZxWeQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXTQpeXNxWu3L/OH/pvKU35dAZFrI0PoFRlqsRxUdyaVp/61yN
	zAl6N7JtjjIrohbTU657V2dfzoK821+m7CQ4fkqUnAgRLoap+QPhIufQ
X-Gm-Gg: AZFdTZcERX66TKbIeq+Hxh8g5VCyKxRsEJOw5uUOUO7iT8wbLTscPIGAfP2O0bu+Uip
	HDhyl/vBgjw90/yKRmw6CD/776EZD3tpvpVgQRJUOsEm66tai9hTfK6S0PpeeEicq86lAQ/tgS8
	WJy0sZHrh/sx0JiPE5zq5myGjS2mKuRmll4KzhWJfuYQXYPlj61ebn5NsGVyzDt6JUizJJySo5z
	2X9uzsLksrunGTtkdTT63ddU88Q6rkDrKqgMBeDfzkuunvZd1UKGOHcEpn6fnO7k6PIC3nbQ2Hn
	tAhZf+xdaRC22UYFGwfoCrlFxN7i2aNli8QHgQxjmjtaIGUcj8/i4dBBGMIvo0luSD1dHoeB3pE
	RdEYQa/ceHVlzAp+RfCq7FaUz7LleZls3h8HSPiq0Xch+PLpGTuvnuhyhKDCtdU8Na7SBSwBdta
	vun8c4Zibo7Hjmu0jLMx63xS0xeGyP3VyoNEj5xkK164k2GD2hnpigVHkCCKBWVTiE9jMvxUcQR
	6Cyy1m5JKdvVg/7yHVoCAnxWDvxM/t7d9SoRSPfaGrk5hNIv0pR2DIzoazQIQBhkDnNju5SDkj7
	8jSpbK6Qooa+CfPIp5O+Z6ioWbQFvb8oWfLqviItcptHOYnMt1dnOWJ/DsRNMfKCylTUrt5Fg3d
	ywKNOQ2ER28ClrBUujuZyOEo2vPfLOcNxmyWKFqK2N6hFYoG7OFNFuZd6qdyxqkxBZntODplGAH
	HRa800FUsT/UqGL0/Ag2s=
X-Received: by 2002:a05:7300:dc11:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-38b181e75efmr35452155eec.2.1798636920530;
        Wed, 30 Dec 2026 05:22:00 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm52963279eec.9.2026.12.30.05.21.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 05:22:00 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ignat Korchagin <ignat@linux.win>,
	David Howells <dhowells@redhat.com>,
	Lukas Wunner <lukas@wunner.de>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	keyrings@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/2] pkcs7: Fix digest export for ML-DSA signatures
Date: Wed, 30 Dec 2026 10:21:55 -0300
Message-ID: <20261230132156.14823-1-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAOs+rJWJJ5TZJsYjY7RGOW9mvLdio=MUWASmUTJf4r+AQ4kN=Q@mail.gmail.com>
References: <CAOs+rJWJJ5TZJsYjY7RGOW9mvLdio=MUWASmUTJf4r+AQ4kN=Q@mail.gmail.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Dec 27, 2026, Ignat Korchagin wrote:
> Instead of this description it would be better to include the bash
> script with exact commands directly in the commit message or even
> better - add a kernel selftest.

I wrote a KUnit test for pkcs7_get_digest() with three detached messages
generated by OpenSSL 4.1 and ran it on v7.4 (arm64, QEMU):

                                       without     with this patch
  ML-DSA-44, with authenticatedAttrs   len == 107  sha256 of the content
  ML-DSA-44, -noattr                   -EINVAL     -EINVAL
  ECDSA P-256, -noattr                 sha256 of the content in both

So for this patch:

Tested-by: Gabriel Rondon <grondon@gmail.com>

I have not tested patch 2.

Ryan, if you are not already writing a test, I can post mine on top of
this, or you can take it into your next version.

Gabriel
