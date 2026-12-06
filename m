Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598762;
	b=xk0HejH0yI4Ez1yNkAggL+ft0KJyWELJ9vhx7Bgotc/99oemv6/cqW7YL+tsFZhLKdVf
	 S0e/t0UGXzB2mrDnpuvn7QCzIATF9jSLisjW9z5qrWpMQIslXPiuUF4tMQgvwGComwgiN
	 WVF3+55MpuKd3V3pJFfriSEfX9tuZALkZuNJc75ov3uZqtiHu8RfT1kyv+LqV/crH6c38
	 wjUTxKUxNhRRgMVbS2h1h/Rd25DkXmeA0L0xem6/YpJRQphQ9jA+FNZO49IpOsbC+TYHJ
	 eHXkVfoxKLVePPMGxa+ZCAnFdrdKI0SLxvBwH+pEipDlbzGZj5r/q7vGbAorDqQtEgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598762;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EsIgpzWlmo8rgbL8n9J+AcPFKdmaKBSrI+fr5EuDZVM=;
	b=txig55pZceaLmpBWHb/kfk3RJWUQ6nVdO6S3yeWqSoWCYvh8fzHwe7vwXvGa0UHdaWvL
	 CSYSNJ5TbPdmWgTKnBnz1O5tbEVY5sfuV3sO8+6/UayVkWsnPN5eSWNR31XlPHlZoroZH
	 hLsDWTxs4KpWHu73uV3WWLIfJ29y5Qg8ZP++T1dlPBS5vS5w5rS+Qwp/NhnEyjROMQmkL
	 fXUP81Jjcq8z0AJIctA2j170qLx1gmLNi9cow5/0N53IwP2ylZ7UgYab7ZUPrCxOQgWeG
	 PQkdeLafEQQJE+uiXJUAqNszdoDDmXUXsZJMpDvaGCKx4lu8D4kHfqA7iu4HaILIcEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jk3WU6OM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6D0606A31F;
	Sun,  6 Dec 2026 23:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jk3WU6OM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F33D1F0092B;
	Sun,  6 Dec 2026 23:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598762;
	bh=EsIgpzWlmo8rgbL8n9J+AcPFKdmaKBSrI+fr5EuDZVM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jk3WU6OM9o5/nutW6Nexi98tuQke6xXyjNqW/cATRWn6q7u9K/C5uvQLKeBYUoD9/
	 Om2bgpyvYnaHPT6xlbpZofCbKHbkXqQCp4qDdnOiVNCQz2UGz8iqrFsD4pM+CVJP0m
	 8PtSQ5+LiB4XwI8r8PqP5gRY6Qn/Hiw0CjxTqn6RPbAPBEv7M1p4MlzfP2SbEm3AsN
	 IhZyaYJQinq9RPEASdWRD/4OgWLu60o4GWHP7xXQM3FcdnENAaxbxclKCDjkxLLS7f
	 Aikyu6KYv+NxKY9krS58kdHplIgr5WXCV/24cFS8dLtpyrJ7J4ixJBhg+i+uyreeCL
	 6tVL+yTdZuKoA==
Date: Sun, 6 Dec 2026 23:12:29 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: Aditya Garg <aditya.garg@linux.dev>, Bjorn Helgaas
 <bhelgaas@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
 <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin"
 <hpa@zytor.com>, "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown
 <lenb@kernel.org>, Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski
 <brgl@kernel.org>, Sven Peter <sven@kernel.org>, Janne Grunau
 <j@jannau.net>, Neal Gompa <neal@gompa.dev>, Guenter Roeck
 <linux@roeck-us.net>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, Griffin
 Kroah-Hartman <griffin@kroah.com>, Hans de Goede <hansg@kernel.org>, Ilpo
 =?UTF-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, Sebastian Reichel
 <sre@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, Wim
 Van Sebroeck <wim@linux-watchdog.org>, Jarkko Sakkinen <jarkko@kernel.org>,
 Mimi Zohar <zohar@linux.ibm.com>, Roberto Sassu <roberto.sassu@huawei.com>,
 Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, Eric Snowberg
 <eric.snowberg@oracle.com>, Paul Moore <paul@paul-moore.com>, James Morris
 <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
 linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
 linux-acpi@vger.kernel.org, linux-gpio@vger.kernel.org,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-hwmon@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev,
 platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-watchdog@vger.kernel.org,
 linux-integrity@vger.kernel.org, keyrings@vger.kernel.org,
 linux-security-module@vger.kernel.org
Subject: Re: [PATCH 07/14] rtc: add support for x86 macs in macsmc-rtc
Message-ID: <20261206231229.17e0a8b6@jic23-hlaptop>
In-Reply-To: <20261204131619.5059-8-atharvatiwarilinuxdev@gmail.com>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
	<20261204131619.5059-8-atharvatiwarilinuxdev@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri,  4 Dec 2026 08:12:47 -0500
Atharva Tiwari <atharvatiwarilinuxdev@gmail.com> wrote:

> Make macsmc-rtc work on Intel Macs. The ACPI RTC doesn't
> work correctly on T2 Macs, so the clock from the SMC is
> used instead.
> 
> On these machines the time offset is kept in the SMC instead
> of NVMEM, and the clock rate is read from the SMC too.
> 
> Tested-by: Aditya Garg <aditya.garg@linux.dev>
> Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>

One small comment below.

> ---
>  drivers/rtc/rtc-macsmc.c | 132 +++++++++++++++++++++++++++++++++------
>  1 file changed, 112 insertions(+), 20 deletions(-)
> 
> diff --git a/drivers/rtc/rtc-macsmc.c b/drivers/rtc/rtc-macsmc.c
> index 8fe883066..900a46339 100644
> --- a/drivers/rtc/rtc-macsmc.c
> +++ b/drivers/rtc/rtc-macsmc.c

> +static int macsmc_rtc_read_clkl(struct macsmc_rtc *rtc, u64 *ctr)
> +{
> +	u64 request = 0xffffffffffffULL;
> +	u64 response = 0;
> +	int i, j, ret;
> +
> +	for (i = 0; i < 4; i++) {
FWIW it is now generally considered fine to do
	for (unsigned int i = 0; i < 4; i++)
in kernel code to keep the scope of index variables tighter.

> +		for (j = 0; j < 40; j++) {

I'd do that here as well so it is clear this j is locally scoped.
Ideally add any info you have on why 40 times.

> +			ret = apple_smc_write(rtc->smc, SMC_KEY(CLKL), &request, RTC_BYTES);
> +			if (ret == RTC_BYTES)
> +				break;
> +		}
> +		if (ret != RTC_BYTES)
> +			continue;
> +
> +		msleep(20);
> +
> +		for (j = 0; j < 20; j++) {
> +			ret = apple_smc_read(rtc->smc, SMC_KEY(CLKL), &response, RTC_BYTES);
> +			if (ret == RTC_BYTES) {
> +				if ((response & 0x7fff) == 5 || (response & 0x7fff) == 6)
> +					return -EAGAIN;
> +
> +				if (response != 0xffffffffffffULL) {
> +					*ctr = response;
> +					return RTC_BYTES;
> +				}
> +			}
> +			fsleep(1000);
> +		}
> +	}
> +
> +	return -EIO;
> +}


