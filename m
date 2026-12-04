Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402755;
	b=ZgAIPOzHEblaX3i78xVWkxmNo/y3P7DfOWLtfAR12R+GrmxizCZbvFe717vHQ/owPXsQ
	 R3rStZ4bB6AAZTdlh0xMEwyv4BGl3/OKyO9KZp48bdkkJp2A4hCNWc4BhbE+HCHLz+QeN
	 AiQ1Z2OPmNEDQ0GmE1U28TU3GLMqDQlInHRkqYPFm9Ex8UtNptpJVRkqWq2B5r3hgo4TL
	 z9RJ49K9krleParliNKPTAyhT5w7txyYd9E/C1c0vcD6193dfEzOG3Oahi/XzZUP42pIm
	 A9ccXW4ruoem/7g4oD9Q0OAsUzs1Pb9hnY9t0TI1DM8km1ZJkExM90fCDbNY8Gk6pgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402755;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=MW8qvPw9zl8vc+Pezycd3f9EIPvE653AK2g4Pmu6ZPA=;
	b=tgqCZKaABsARqo7ZmmJcvgmg0egEZ7MClaWamljlxrbVG/6aO39i2UAKZNJOPTTTd3T7
	 SR4OqXqYqnxX6jgb+MSRnfFfeqxpU5Dw/jcH4/q8/OlaIufnuorpmaxkjtJ8MIC3JgCXb
	 28JxFCo1Z+VgB55h3QiM35P3a717N3fQEAvNcPAiuSV2v/tZFM5i8Hi6DChZIYzMHMk5E
	 6gVfpgCPnqr1LSY3eoV7EfQyGoxTuMOYudg9CHtWY0YaBhiFPiWMnR7FtY6EWCXKJUL0X
	 mbsUwnbOic8sQTtL/fRHvSPzRELF8Y6rS9uHLfP8HW1RJ7qmVb5M9OAmPaufNFAiWTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5TyWDZW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D84606A322;
	Fri,  4 Dec 2026 16:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j5TyWDZW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AFBD1F000C2;
	Fri,  4 Dec 2026 16:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796402754;
	bh=MW8qvPw9zl8vc+Pezycd3f9EIPvE653AK2g4Pmu6ZPA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=j5TyWDZWYLHELwIkHBCNBa4YYkd1SHW1mkA+ipGzs5votg/5OJO8kLKfaOj2vY0Ln
	 3PCcqfNpm9vMhvdAjFJWcwn/YA7jeW/HlKFU8tGM11z4JDe99IihcOYg3daN96huAP
	 EizPazCGI5dOHI5RjdKSq40VO9s+CWinw4FJCupHsNA7G5ifMxYWjya0hHu9IWBU3u
	 IWPGXSc2NYf2JJ76hOXIcpv+iO+a3qFZLjLhS1SmZCiHKaDqvfo+gJxp52cHTAH9j3
	 jF1+E8V3U5jtLtVX3paAPBQr3d5gdSOoFXWtelQpJ29o28zcJ2NxpgIV3qzEmHloij
	 lSlAWSHaTs4zA==
Message-ID: <a5825a4c-8a5a-46f8-b3be-1f59b35b416d@kernel.org>
Date: Fri, 4 Dec 2026 17:45:41 +0100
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
Subject: Re: [PATCH 01/14] treewide: Add backend for macsmc
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: Ihor Odainyi <pv4k@odayny.com>, Antoine Sidem <sidemantoine@gmail.com>,
 Aditya Garg <aditya.garg@linux.dev>, Bjorn Helgaas <bhelgaas@google.com>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
 Guenter Roeck <linux@roeck-us.net>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Sebastian Reichel <sre@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>,
 Jarkko Sakkinen <jarkko@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
 Roberto Sassu <roberto.sassu@huawei.com>,
 Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
 Eric Snowberg <eric.snowberg@oracle.com>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
 linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-acpi@vger.kernel.org, linux-gpio@vger.kernel.org,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-hwmon@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev,
 platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-watchdog@vger.kernel.org,
 linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
 linux-security-module@vger.kernel.org
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-2-atharvatiwarilinuxdev@gmail.com>
Content-Language: en-US
From: Sven Peter <sven@kernel.org>
In-Reply-To: <20261204131619.5059-2-atharvatiwarilinuxdev@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 04.12.26 14:12, Atharva Tiwari wrote:
> Split the Apple SMC driver into a common core and a backend
> that handles the actual communication. The existing RTKit
> code moves to its own backend, and nothing changes for
> Apple Silicon.
> 
> This lets the same SMC drivers run on other kinds of
> hardware, starting with Intel Macs, as a replacement for
> applesmc.
> 
> Tested-by: Ihor Odainyi <pv4k@odayny.com>
> Tested-by: Antoine Sidem <sidemantoine@gmail.com>
> Tested-by: Aditya Garg <aditya.garg@linux.dev>
> Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
> ---

Why is this is a single patch? That makes review very hard and I'm 
pretty sure there's no need for "treewide: " here. You probably want at 
least few mfd patches that prepare the split, then one that moves the 
rtkit stuff to soc/apple and then probably another patch to add the ACPI 
specific stuff that's in this commit. And the gpio changes here probably 
should be separate as well.


Sven

