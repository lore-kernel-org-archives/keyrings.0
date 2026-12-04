Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405194;
	b=N5V5sySrXbzfuQq8fXYjDN0BvlS0FP1FkMIVJUuS0OMVc1IE7iptnsDHZcgpKikt5Hr7
	 hrj6AxS7QEHwaPqZgAJytrwKpEWROwurvTMhw8AZFD0hKYkXgHjYV0jQofXLHew+hM0RZ
	 IqXHYaa1LmK+790nlXCkm1npfnT0pGmibYX5z4E26ttXbqExWauD8sRkH7V40Pvh066nI
	 QjCdCfG4XIExf3+3TuGjevPsZzIav4MQdZdn/nwW7ciAMvQm1JwSvdkhJMDTDbXjgL1Zb
	 Bveq48Irb32TozuRtTH9KpFongGLpiYdBofuTSDpPboQef4L2d0aWD70JjS03jXfQ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405194;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=mcldyejYNLKN7xGRBURdhG4sBSJOrExKnBRIIIre0CI=;
	b=RcwaAlc39/BmfXieP/KShFfhC5cJi7z8eIskOR2G7oKZ7mZcrt17Rn4C/Zwc/iizbtSd
	 Z2Bv4USqz0BJSM7CHdiTaYXGCATrddzGCBd3TbWiNs5Wv2OeUkiapteD8+wyFJgfdy6Lh
	 caTONy5tiMQrL6QR/VIKqUEpNNlXh5twvjJXzOQ5KxzCce847lbciUwjZ62kzK0jvAVMC
	 LxOIPty/YCZG4kPBUfPzJ7nJYfN1u0Xj2fmpUWnxHYtL8KhuWvkKrF5Awwso3gpnQbckh
	 7X9r7DO83XIJ6hzBKJiZEnp7r0lW0IN5kzEkK2Q2+K4Stu3LVrE8732ronEN/q3JguQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnEgatiE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1653606A32C;
	Fri,  4 Dec 2026 17:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnEgatiE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9E301F00A14;
	Fri,  4 Dec 2026 17:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796405194;
	bh=mcldyejYNLKN7xGRBURdhG4sBSJOrExKnBRIIIre0CI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XnEgatiErAYeT1dj2wP/xGqER8jWNJ0ijTQh9FT2OQyN/NNcEfKuHb6bEDSzRvO4k
	 p3PNPgIEvtKNdoDreYdmbTxDP/1pyw9jrj4rWOa8Och1241atDxmvDajXWIYWxhG0j
	 YFej0OtOqYXov56bQkIjvOmGXNn0YQSG04iMqS3wdzth65WqG1ZKRp//WHrwNRJ5WI
	 hlwuL98J3Mw+Z3oVjlo0Z9Ddo7IiuTF8v8611BCaRafCEk3Rena1wIKHOmDnjGJCwq
	 1lmJVIrxOyOeSOaU2lWku21JdUh/kclZ8olGOZenuCEkdVT9MMqZfdDr9RAkZYgcy0
	 YuEMXWpxpu1WA==
Message-ID: <f9811ca2-3d8e-430b-9810-63e600507c36@kernel.org>
Date: Fri, 4 Dec 2026 18:26:21 +0100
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
Subject: Re: [PATCH 07/14] rtc: add support for x86 macs in macsmc-rtc
To: Aditya Garg <aditya.garg@linux.dev>,
 Andy Shevchenko <andriy.shevchenko@intel.com>,
 Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Len Brown <lenb@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Janne Grunau <j@jannau.net>,
 Neal Gompa <neal@gompa.dev>, Guenter Roeck <linux@roeck-us.net>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Hans de Goede <hansg@kernel.org>,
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
 <20261204131619.5059-8-atharvatiwarilinuxdev@gmail.com>
 <axLKYu1AxH7NJF1Z@ashevche-desk.local>
 <cfc2d2b7-0f7a-46ba-bee8-5cdd23ca06e1@linux.dev>
Content-Language: en-US
From: Sven Peter <sven@kernel.org>
In-Reply-To: <cfc2d2b7-0f7a-46ba-bee8-5cdd23ca06e1@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 04.12.26 15:48, Aditya Garg wrote:
> 
> 
> On 04-Dec-26 07:42 PM, Andy Shevchenko wrote:
>> On Fri, Dec 04, 2026 at 08:12:47AM -0500, Atharva Tiwari wrote:
>>> Make macsmc-rtc work on Intel Macs. The ACPI RTC doesn't
>>> work correctly on T2 Macs, so the clock from the SMC is
>>> used instead.
>>>
>>> On these machines the time offset is kept in the SMC instead

[...]

> 
>  The logical split is good enough IMO. Pretty much same as what Asahi Linux did. 

Nope, this series here is *very* different. Please take a look at those 
series again if you truly believe that they are similar. There was no 
treewide and similar weird things in there. There were at least three 
separate series for SMC support because a single series would've been 
much too large.

I've only looked at the first commit which could probably be its own 
mini series that could land first here but I wouldn't be surprised if 
the other commits have similar issues and should also be split into 
smaller logical chunks.


Sven
