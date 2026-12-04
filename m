Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=oHIzIKw+7eII3WTNj/o8tz+4xLcgf+2nc0HaUHi3kDbDzLfkbIMeeAT/L36dBHaQXV2x
	 E+3K1+0PaoT6U5RpUIxwJPdl0DCEz4lR6AjW9uYEyCZuEE7yjs1DCy7V9mb9gD5CE6rMm
	 R4kdIjv227GO19DUlaJVOek1SAJoCeePNZcLzXhNIAVCLMVTXSCkywu352deyzOtn5hso
	 xvmcI+Q3EMB8imE439RbuTRX/t2Q8ZNCrLxr4Ta6DXei8TM7UX/7Jk3v7sCuWKY78MRXj
	 MwmuMosiFBOpESzcoVfGnyqXLj3jpnEBFLOoh5tPj7fYrkMJ2t5i7UN1lUM+0LyBLnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=rDzQXp8U5ihTmDSia38F4XqAFbllni7uO2iSiHMeakt34T6YRt6puZmuiymP1aISSwre
	 xcXpm2yxnCHsQo33A621rmaYukESldghV9Ohd205Doc6eCPByMqV3YMUN3h8+wASHI8rs
	 tADNY71uPPgsMxy/GM7eEiUlOR62o1kglZc6Lziu9jCzbNqYm+pneHm7PiunAjM4uoZJr
	 ca8xQw9Pbx2fBwuDdHHT3cGeZsaYKDHSr4ebXqsd7HKNJqgw+vgH4qoGpaTONhRevswqP
	 1k899XB6UittY/diyw/fR6vN8uJr/A65MJM8qaVP6g0u4wOcdODTQLk5uudtMchDfQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F45606A330
	for <keyrings@vger.kernel.org>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9F45606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so1927578eec.1
        for <keyrings@vger.kernel.org>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=li5XPisHZojKZ3n1NL+I3d3DnIcxNcnl4VkUm6ZZ2d14LAgLpbo4/pyIFh1zy1e68B
         Pbvs7V7be+bHr1JXfvsnsgc3e441gS0zOIfGDcsevoyn98VyYJ2woNw81fWSUwM8vtRC
         rHjg1a57T9bwaOM4GH1lV9Dt+NXMoIbPb4MD2zhUBbd7z24MLON7di8ruPMKpX/j4nMj
         NfNfoDx7BZdviMQSFWNbb6kjD0NCHpKigPDQvKXfO/GUi1aizJGDLVwmMkvQtOatyk+J
         OARnTTTpKWnjiCpvUA4YAbKUeBV2caXA81XV8zNJqzwA3bJRFcBxmVfoKybDq5l77MpO
         +R9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=HTUmh+hCH1EbjAfynMjAVI+nb3osns7KKqCFHmmp14ILe1S5wW21d9Fd0wJdJBUXuv
         cn6EUP9Hsytf7nXsJTwqqvdtgbM+epHFDQWudHbdRyjezFUTOPt3NujTpNbkQtn1uxd8
         hcmk1ackn9a4QHgdmWZL7BVQYZDcAYHEvvNovipX5LZGwESOL13DUq2exr7YuLZbah1F
         ql8BX/cCY2H+InXQMpNcAxucBffOoJJLE3ygXPyFRmtFhtcmQAYrr8DfzoY2S3l8J11q
         XcuXisjSrb0tfC1LdQD0PacPNcjLgVrpWYH6v1L89/rUsUNYHCUsaQsK+qhs6RU/bNGh
         awUg==
X-Forwarded-Encrypted: i=1; AL+hErETzPMXqdwcFGbH3hL3sSFsgVyaOjdeE4HQ4hBSTAkVmAcRUcNp380oFOWYj6+U41VS8nMeTxbI5w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHbymG9M9327m979U7WBMERJfo0ICihT8BPRbn0gBTtHYLU4Z7x
	va0xqEHxtiSr3TgU7n4e40YZZrs7NMlA0SkZ3GBMNr+468iyBDNjFRY=
X-Gm-Gg: AZFdTZfYRylTgTmrns8iJWlOu8mEo/in+XWjBJaXbkcZPQD/275l6ciFcrVvH2UqkGn
	q7PZhV2FvIOqNIdRQEl03sCgohlKZve2orIGhV2Y0rlBHWCG5Mp6SEiVILci6D9phPU7z1BfqeA
	7P4I1Fy04d7idtLtOkp8T/Nr5LOutIxKqoXHV3Q6a49ykZhGWa3tGn9nnsOkSp0Xpih/bZLu4vk
	wZaFwLhCvOwf0iHyYUXinL0WP2+VZhQmnGs5s02XBvMtCrdlkuFxMXdxtpTX/SpUlgPDO1PM6sb
	7gPLpKVUbUyzywsVNunc2XuoDKDnsebo7C7kecq2HKQ6+2+/aj9YFpyOUZNRR51PbzcwcMrCsWw
	su+3FqL7fEa/EZh+t/S8Lzy06Zljni3Hzao0wK6hsKE0vA2ZP6jKoQOmJR6/SZk6EDlFmPwjmBv
	FMw3qkngkSdAb4RPWCADhHHzXkvOlCfSMbo2i48ylYdo1yFE6dzNv8/MeJvfIV4+TGCcm7Ls/RM
	3q0K/rSqKmPJtic8+CnDeWpCrXR62BDN0CQfyRueL/0wy8Bd3C8SP/U1QgKPFl9zmrSigQXNZTt
	+MiCMjSQeK7WSYFODCPaEopNt+/lOE1HRrilBat2p56pRhWvrvgEl3R5sPphgA==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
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

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
