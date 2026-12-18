Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609250;
	b=BiYmRcRW3ylS14u+4rCpnJvMF0r7YhiFR4aJh+Z1a8E52YSoZT0xxg/PpRoEyHK1lKvt
	 j1WEnmwIdHM/GU51hNI2m5fhF84DE6juNnE0hhOZRyqmdauIjvTC9NUGhmfLtJRZgawL7
	 bZ80tssbnVva1MSPN4ozD8V93xPjubFCr+fp5tpSRUyrSczayLKE9180ujMB8Ycw7P+IU
	 qHXHOFBXFRi4NIS1pGE3vPAzfcQJoNr7BC8ZkJVSTvTTWJfKqmv3ATW3PrSmQZ0HnZ9Ex
	 jR09mYuokiT9KLMndO4xRpn9SRwVVNELUnrXbACPx1TOJEk1RxoVRvd/ICU0GLjB6Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=C0p1Q5PXa88m0T7Puv4WQ0FHlehy40eXhv7niDDG9ZE=;
	b=XOfPHXJNC9/u/UaRxTainrJrlveHwQANIVaxdm3Lf7au80X2LMiDkPlG/ta2njE3ElYl
	 ugm/iMoLYu7lok7BUwhg/IUamark5r4u9oHzda60yS8VJieZg/Qo1UylaB17C6QtwrFZ8
	 yAzmjq5DgX9xmy8zwDORCC7sAQymkGplov10zgU8YEyqzlVPET6YA0+4z9R0cCZgSeiGw
	 QBe6FJVp4RrD+wWP9GwISnygeU5cYvDqvfRMSt1Xet7N3guSjTljNc5L8m2oiSMdlLNx9
	 0vZJ78G8GncnAy/SHalyJuVidWkFlC/C19ewXZsIXPzPZK0ChZ+uvAIbyOrUtu39HcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=a+9fpAz8;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6559D606A32D
	for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 15:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6559D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=a+9fpAz8
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-721a72788bcso780790eaf.1
        for <keyrings@vger.kernel.org>; Fri, 18 Dec 2026 07:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797609248; x=1798214048; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C0p1Q5PXa88m0T7Puv4WQ0FHlehy40eXhv7niDDG9ZE=;
        b=a+9fpAz89DCWieWGnyqgK9M4cKLeTiRLJHP5IKvrtpZpitw9QuAeVTq1UYMaWDKW/u
         iLKYdyFOygtleaArcDnTPiJe3ebpEMf0wJFhF0FJ2u0iqIa+XKbk2xJkFmJmOQlpBO3E
         B+NRPubGuZXSRke+WelLHAZNG5ienFv7g7ixt9OxJRNQWKqQI5dIYqZaOzeZmecErj88
         GkDj3QAG0jm6uHfJC4wAQEwlhPjByIznxJkRBxDgOqwQrU3Uovp23HcwF0aIz0jLW01u
         uNorDGtI/7ua5bka2a1iWrggTn41/s6Uw4zsobqUYtirGCC7t0o1FbaBVude54ORTogf
         rHgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609248; x=1798214048;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0p1Q5PXa88m0T7Puv4WQ0FHlehy40eXhv7niDDG9ZE=;
        b=PAWUYrX9yyLwiPL/0UQcIfaGSR9ysmKzyHooOKRFJTTr3GA+TaTk27XI/uNSkejfQd
         RXwwkXr6VHNTol9nSlEh7pxyVVgfGZgM3tEXlH3yDM+48raJnOpQ6kdaWAxoaQe8VdNh
         L45wE59nqJRNm1EMVs0rj1UCfAORGTdKTgflboRXLClA56m6qBCKC8MlkLzyOCohc/tj
         ajrfydswwVo6wFLRv3VT+SkU5SDOlsSPrNqFY1d2aiAA3dz0j3Pe/onMsrGHMdpfDWD0
         8wWDtI1/QTUFnC2QGs1uRwIvQ4RUhyCqsPwdzCSBOSGNzW+rLeHxbuuKlgUfyjkA598a
         Jeuw==
X-Forwarded-Encrypted: i=1; AL+hErHV/NL9vUdrYTwqWd5wsp+ZVDB3QA8GOE79cI7PauoDNezvDwmLJ3YZzsTK3/kCVR1waqSOnzk7yQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpjgnPi0xmcwn/PsBjju8A/4r2wvrqlVPv6PAlLdsATUx+3AIr
	b5mjPIcWW/faIIzpUTV1UYPAnxDuvUHk1071q3+Wy9xo/QHneaFm4tbevAP24pEug2g=
X-Gm-Gg: AZFdTZeswtrAkNZ9U4g5ZowIA/l8LkqmEZLnapod4HdxPKi2kEE1kEOPgKyg7JMB8ze
	QTdVToEV8jioozBuuoaNG6bb+2yRa7p0PQ3zrKHLcQMiN1RQodjpYlIeK5rtbyKmCIZDO1xV2M6
	Yw3u9A2pm3LBZRTYq1cwHhO3+sXP4ycrPFYYbj7OH+QTWfZs5ZWRN+QzWgTr8e+DEKpGcgQvFuS
	oQ2ruFv1bNxaYmSGaaVYipQ1X5x8obm8WsGaCys8c+GqPVeKAzQRnB+JwMWkguVZc7cjVtcgtHg
	W1ElwZIa66umPLtWWYPU6OgSmvtWOgihYLwdTtvNspj62VAxKOcEfF+0++Ls054JylrzsGvd40a
	vJ3mLiyE7DWHF+oJpttSw++8t6R/3h7APKuMt2duQCL04HRUQBJWKdBGZ1DdLAD66HTIPI6WYJF
	KzwfDA8QfmSQ3s/aygcrJmEEIpa+tGWeyIzMn7mwjpt/oPN7E72Cz7nG0qLlvVARs/V9SmF5i9T
	gcMOwHk8/uXBH+lbFWlcjDtXedyJoC1Ux2NhP/Nm3hzecEdQScCwFlSZllMMibbaEd4PV3jiwmB
	pDwueZgW0ZkKZhQaeahQoQUe8R57PVgYwpXCYEu83e0koWObYjKGjK2TkxySu7Q2RHpFjTDd1KK
	mG2MoA9LtL/04DN53t7owUZrU55fdHBVp1n6Ht0W24uTHUCS9TflDJgmPEJEREXC0JIrw
X-Received: by 2002:a4a:ee04:0:b0:71d:a6cf:9da8 with SMTP id 006d021491bc7-725d510631amr4030217eaf.36.1797609248331;
        Fri, 18 Dec 2026 07:54:08 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2f2e70sm10802622eaf.12.2026.12.18.07.54.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:54:07 -0800 (PST)
Message-ID: <f5585ab8-0ef4-45da-938d-d8775246b0fe@kernel.dk>
Date: Fri, 18 Dec 2026 08:54:05 -0700
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v12 00/11] nvme-auth: switch to use the kernel keyring
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Hannes Reinecke <hare@suse.de>, Chaitanya Kulkarni <kch@nvidia.com>,
 Eric Biggers <ebiggers@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>,
 Ben Boeckel <mathstuf@gmail.com>, Martin Belanger <martin.nvme.dev@gmail.com>
References: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261218-dhchap-keyring-v4-v12-0-e6c531595986@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Will you stop respinning ours after spamming with a v11?

-- 
Jens Axboe
