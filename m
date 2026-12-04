Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404256;
	b=yZmW62LUuv5+L6AIVzS4pbZ2ndCUrEhtizO5dlmaF1Uv+eWGPj8sy5TEukRPwgBaAn8w
	 UmDje0lJ6aI2sya7Q6Qdii2vT/Lf4lO42c8i60UjaKtazhEVQAOopBR4AULMYIs9Vclaj
	 gce80LDY0RY5U1LnqRXYWkNpWZ02lqO5izcePXAl5quenBu1WDQnvpro+R3UOiz/y8w57
	 6FvnI+nSLgavuXvlK6xomvu4GzqJXzS5H8VaVjqV9jPUd6jLk+0LXAQNx+0h5PWA9GUbU
	 LUk+thvmR96+B/GeqdL3lX4yhCFrAk6fz9tAPaceO7lWfwyV7kKroOBn8EFzMxGGelw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404256;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Content-Transfer-Encoding:
	 From:Mime-Version:Subject:Date:Message-Id:References:Cc:In-Reply-To:
	 To:X-Mailer;
	bh=6O37+YfLqnP7Flhw1oSM/t2q3xf7ypg8s0oNlo9xuV0=;
	b=l0SM/gETNkm3pcdnZPJ9th1Ohm2oRTrWdia+s9zmYAcN+1u+AmqmSPS0qnEHwx8VrX+L
	 iEDwopl/sFO+A5WKiqdM+yQqvRkKa7nIp+dMJJB6fOEWfLpHSv6CGDTBBpz13LpPAd2uC
	 Jgsg4yScTcuDSp9+1wxftxvA56vKbl5nBWe+ROJwyo+l/ifZ8VS9r6JlTrn42ogQlGEcF
	 g2CXj05Lqz9deLlZMdDld+3f+1YVlnIfYnZ83vu3NaQORxKLi4qyCiHk0pczlSd+n8/Un
	 zL19KBHzqK2pXcUvJSynzDSaGLFOf9wTe3f8HJLNfhrbErG8+H0/BvoFAobz5fiFQSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fsP2IZyr;
	arc=none smtp.remote-ip=95.215.58.28
Received: from mta1.migadu.com (out-28.mta1.migadu.com [95.215.58.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94118606A68C
	for <keyrings@vger.kernel.org>; Fri,  4 Dec 2026 17:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94118606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fsP2IZyr
X-Envelope-To: keyrings@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6O37+YfLqnP7Flhw1oSM/t2q3xf7ypg8s0oNlo9xuV0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796404251; v=1; x=1797009051;
 b=fsP2IZyroKlozR3pb9tJpOi6JuuXNGAaIrUc1zqMR8StIz3R3r/Pb8F3299lCyHrYrsDSUP3
 ZHhBuM5DcmiFJvg/LrRQRFnPLYebWmBbg2esrz5YP2O6ak6yA+QSHWSmd9HKJ0o+kWd2cUuZedp
 KSTMa0DbmzajLJtFKGQqe/ac=
X-Envelope-To: keyrings@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 2dd71f740a0a2f62;
	Fri, 04 Dec 2026 17:10:50 +0000
X-Mizu-Trace-ID: 2dd71f740a0a2f62
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Aditya Garg <aditya.garg@linux.dev>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH 07/14] rtc: add support for x86 macs in macsmc-rtc
Date: Fri, 4 Dec 2026 22:40:34 +0530
Message-Id: <1D792D87-F2C1-4A9C-A12B-5461A7B39660@linux.dev>
References: <axLzJ855jcuues_Q@ashevche-desk.local>
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Len Brown <lenb@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Sven Peter <sven@kernel.org>,
 Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
 Guenter Roeck <linux@roeck-us.net>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>,
 =?utf-8?Q?Nuno_S=EF=BF=BD?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Hans de Goede <hansg@kernel.org>,
 =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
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
In-Reply-To: <axLzJ855jcuues_Q@ashevche-desk.local>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: iPad Mail (24B156)



> On 4 Dec 2026, at 10:37=E2=80=AFPM, Andy Shevchenko <andriy.shevchenko@int=
el.com> wrote:
>=20
> =EF=BB=BFOn Fri, Dec 04, 2026 at 08:18:54PM +0530, Aditya Garg wrote:
>>> On 04-Dec-26 07:42 PM, Andy Shevchenko wrote:
>>> On Fri, Dec 04, 2026 at 08:12:47AM -0500, Atharva Tiwari wrote:
>=20
> ...
>=20
>>> Overall impression that you copied'n'pasted AI slop without much effort m=
ade on
>>> editing and understanding. Also looks like each patch requires a logical=
 split
>>> to a mini-series.
>>=20
>> The whole code is being developed before AI was compatible enough to gene=
rate
>> all this. Thanks for the AI insight. The logical split is good enough IMO=
.
>=20
> Not only me thinks otherwise.

No worries. It's probably not worth discussing AI here anyways.
>=20
>> Pretty much same as what Asahi Linux did.
>=20
> Is Asahi Linux now the Golden Standard for the Linux kernel patches?

What I am quoting are patches that are upstreamed into the kernel. I believe=
 they had similar vigorous review like these. Nevertheless, Sven has pointed=
 out the errors here.
>=20
>> I would be nicer if you could elaborate the split by a few examples rathe=
r
>> than just making a statement.
>=20
> Examples? Hmm... I'm puzzled a bit by the request, but if you really want
> something, take any of my 8+ patch series in the past from Git history.

Well this was a reply to a comment where you were asking where the author wa=
s for the past half year. My bad, I replied to the wrong email here.
>=20
> --
> With Best Regards,
> Andy Shevchenko
>=20
>=20
