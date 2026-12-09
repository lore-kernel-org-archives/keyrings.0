Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796846718;
	b=qafTDUCIMyYtiOznqCiQEuY1eddYUZqM77EQUbbYzUTcVLv2i3I4oxTeFO4KIfEnokgo
	 blU2zpkHx1QbxkrUoNGJ2ijvDs6PLMSsKbL1L3ub8J6vjHj6H3rBGDf+yIWnFbrY0OUEh
	 uLKMlfQGPWjbajtPp0V71gd2w22sdbFh875iSx8iNSFT86LkRe9IcoNhHBHqIVSLC7BoF
	 fK6xe6W8gBGBTFADv+8E6c56MvnOrbFvM32HZSU/ndoTcUYMZvJLOEUV3SILg1y/02nv4
	 CMXUS4h3fr698KIjzI6zM/l3zZ7QedqIDw1Rb80077RSo/SO89Msj8YfrC3OpOFkEyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
	b=3qXhDDpAwTjV7FMA1KQIhCWcocPUY0p47ztZAlfsuAClbOVabo4SBQSHxk7+4gf1Q+8A
	 mb68i8sXgW8/oEKokFOEwK7c4Bo4aOt17+htIso+GmC49ihf38+8cXmnQAEUIiVeZcjkX
	 1Kes9xnrBTZu764tX/8/LZ1SQXYpJ/TopHXePhsbqlB+wcs3tH3O6gU2BoUPoHR4js7LV
	 OqzbrMXMa6QGJhL4HXwlpA0Clyn5zSuHIUj9EKcqx5XNedj55idSUfa5MXX9VLns9Fy3B
	 xBm597vtBppM6lTolKLJxmko0DNlkYvr2d3A2TPjS7c4Fb1VLmLP08ZgAL2mJZIA9uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bolyki.eu;
	spf=pass smtp.mailfrom=bolyki.eu;
	dkim=pass header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=TuNi1QoI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05CC7606A323
	for <keyrings@vger.kernel.org>; Wed,  9 Dec 2026 20:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05CC7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bolyki.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bolyki.eu header.i=@bolyki.eu header.a=rsa-sha256 header.s=google header.b=TuNi1QoI
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4c2da74c0so8503277b3.1
        for <keyrings@vger.kernel.org>; Wed, 09 Dec 2026 12:05:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796846717; cv=none;
        d=google.com; s=arc-20260327;
        b=IvGJhCENF3U1WG6Jy5jOKEHs6UGYfqBcaK/8tTo8T5QmavN6zoBPqtU/V9yu+LueiK
         np+6eG5pglHGr86IOpTpxr+7OiuQWwZrr2zar9xLOg1vcTqhW7BzY1f4/b+3ygxd7e4a
         Ew4zBGgXXa0voZ2SDUosyeiqije99vkc/Km0PgA47fdQ8o0ZYNDRye/8GDaurihMi4W4
         oTy42EZc3WCGdcooLEAimyRRBDckOlYD7z5z/ir/zlNDZJDzYLBTO1oPmpa2XjCe0vqO
         nMuZC8hykRBlce/D0vkMwxfHgviIbJ2HFLgc86+jpvuIb+EGjZJucAKFmoUH1bHgGocp
         B6WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
        fh=tgOt644t8tpgrUj7gv9jbL252zwJjxTgHaxmYg0ulBk=;
        b=Vk19q1POXcojcSPL1JuayrXtHWsSqHbfMA8eecQsx9iL3FVHD3Y32r/88YHKVJqgJQ
         hCwP01CpRrJIqHYCufmrkZrkv/xxWAK3uGw4DMa1jmsZmBdlRt9OtCxk02n1Z9M5ytvA
         k7JkhQYVzAb047X5r97mz/WoyeqKV7PXeZ7wck3+cugxL0Hl8efUxm9TyAF58Hi3lt/I
         WKhtTpHMBLUJ9reGFiSm9IHaZRMSvHh4maqA1HwBFVdqYpbNxhoF7oFKWhIHe4HpOFaV
         Mf5/5FzFK2Cbak7lY2RtaVLcrZgTVKkUkqXXY+6szdHgk4dB928atR4sA9XLM6g6OgyE
         xFmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bolyki.eu; s=google; t=1796846717; x=1797451517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
        b=TuNi1QoIfFr7yoE6YBdHT+Roy5X6P0tyR8WopdA3tdqMdU6feYOylm7zvMKEKevBg0
         G1r+I/yeuT8gQja4qFsPoqjNLMdUyeymBUMucNXKcSCE9SFWoXlP5hD98XFE9uHkbHV5
         e8vTibaPj03vsp4bjDwNaGax2cGtFSfjGuRbWDTPCJ+Hz2Z9o3yeEQTyDE1c5GKHYzzo
         J0BHSwmJym/+Tuv48FzVf4aDTtLoGWRnOiH9RrFeqLOLL/tK7SjmwqW+zzjORHVnigb0
         HapZ108NSgYO3i85i/qV+ievUi1dPvkYgtGXd1ef47HQwO+GSrHPikrqJyM4/QBtRHpG
         G5mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846717; x=1797451517;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LCYkQWN2QeFVXSqecv6GegpT+6JDCaaUYQ9Dv5bzdkU=;
        b=aaSTRpBzUACA/kywKmwfUIvOdryXZT7xMmyPmJkDbLuI9wXlWqotUe67FSp9bLMvUk
         SVQB368BJtMuVT8PPd1G+tL6IPufTVJtJ3toHQ+ZkqlCdBAXLJswJQUry2wKCK1dNBGC
         2sYNXKgUeCWQOigk6pcAWqCX8KpWJZx2q0d5ffGOmkUzwO+mrwkQsnEjKUeX0FJyny/7
         vU6nC9sfFuJRQkYiEx7yoh+55xFLdCn+jJ3OEDmS/kIdKyPRF2teWxOn0IbfGzI636Fl
         ORDimwKIgw4JihvrtOFhp56WFIHlWDR0yOawIgD+AG/WIezgtUxZ6s/ZmkRnG7iImK9H
         zsEg==
X-Forwarded-Encrypted: i=1; AL+hErEFtTXxk105d0DJd2xq5FDpOlrIdZC+IucR3GW6KFy4xGC2x20g2LzXwxOyqFsgf/bEN8pUGWXMNg==@vger.kernel.org
X-Gm-Message-State: APuU4Z96/Sr25yQx1TvnmDRQ7LNZmU58SAIsgc7CRpx11QJvUVtp1YHG
	CHBVgS1Hx+Q1LCe96M6j2SBrHfU2Xodd6KX44ZdJ/bwEkeX2VUlj6u002XnCnH2MAzFVKsQ7l7W
	BtfCsJVRhCmlqWLDWB3hjl27501FSIIC2Fp4jOpBiyKo=
X-Gm-Gg: AZFdTZeV7voOxWZlrnuRFhnMsTomm8xigsEjVwdusZsuUhNj+GK1W1kkoIW1zPZnTqT
	4JBPJ89svNPeLDATs1NfDmQU+VDxFmAbnIefIIMzgvfYiwJBj3/7OglRJyG3aJOYk2Mlq3rDbPG
	gEr3YixCMFy8912Pp+MUCReZJ7RRRaUl14iQidWh5Plw3uXRt10elmgbnwhA4WejXokQKfnMSFW
	1u6RgOVYTssuAYPqL/Nv0WgHEJGp1vgK4uXB63zQrLT5zZBv17kSTj5OJOYeaA2IYeyyRqNBfop
	u0I+wuLRsefQ/EnI48lJLnRUyHuyzovCLNwpVyxUJi0s3L3laUTe2pwMKHMFuJZWiLkk5sXLGTq
	bFJTtwLuJiENBZ75q3z9sHg+4oCdBZrTJjaynlv3SqxwVdPyO81eR0mtnpR2/jRaKP2Nu05AqQV
	ql1tumLj1nGhDgT46gJXIESBPl4HLUCBJrfJSvEg==
X-Received: by 2002:a05:690c:288:b0:8b5:5da1:618e with SMTP id
 00721157ae682-8b735a95d41mr14553707b3.30.1796846716752; Wed, 09 Dec 2026
 12:05:16 -0800 (PST)
Received: from 726680399651 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 9 Dec 2026 12:05:15 -0800
From: =?UTF-8?Q?Gy=C3=B6rgy_Bolyki?= <bolyki@bolyki.eu>
In-Reply-To: <20261209111108.136545-1-ampr.mhd@gmail.com>
References: <20261106200423.37769-1-ampr.mhd@gmail.com> <20261209111108.136545-1-ampr.mhd@gmail.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 9 Dec 2026 12:05:15 -0800
X-Gm-Features: Aa3M54pa8EvnNUPZa-in3KO1Bhti9Pg7DwHpDIpKpGgIToPZ6mK_T5LCsGUZLzk
Message-ID: <CADaX-_aM_ExC6WH_0qvhet_W0jKn_4zO2mrP=BPOeMCxYB=jXA@mail.gmail.com>
Subject: Re: [PATCH v2] pkcs7: Return -EOPNOTSUPP for data-taking algorithms
 in pkcs7_get_digest()
To: ampr.mhd@gmail.com
Cc: dhowells@redhat.com, linux-integrity@vger.kernel.org, 
	keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Muhammad,

Thanks for reproducing it independently. Agreed on attribution: your
v2 found the
digest handling problem, my report covered the stack overflow it causes in
ima_eventdigest_init_common(). Reported-by for both of us on the final
fix is fine
by me, and I'm happy to test whichever version David picks.

Gy=C3=B6rgy
