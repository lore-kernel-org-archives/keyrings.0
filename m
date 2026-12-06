Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597725;
	b=IpGcTcJgGYIqcCV56vfvUlIILkgDYS9UK9agAPVl48kSCY8l/fnFMtRze7vS5Mh9zrhX
	 NQZO6QsPX8BktzmcRzDJZiYGKB6BD7eznYisLTmvMG2LlUgCQIM4TGyQrSHk2txqTOk1F
	 WyJZJ9ZMGLmg6t6q2JvjtJRsZYlui9TINFGIWTnlJxWMgiP4MaOlwk2CFZMCcWd5ANVZf
	 NaB+Pe6nOGvfa70xZ5TasE4b4O803YCTj1z42YoBFXusZD6nURXHO+3Ljxv3jKAMbwQgt
	 4lJO9INKR2PWolLBIZApDxUacQKiWLPNQLYzhBr5SAH4eEQiclZQ5Qy+KKy13XLlUtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597725;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Gs3/J126PN5Mc7TcA59KDy2zc61v3ymYgRa8gMqB15k=;
	b=Mu3hZRuw5iJq6g5ClWXoixhN0g/JI7uVWvwjd69xc8gn6t2fPiChvtx+mlSCruf4hKnb
	 kiVXD9TKFvcccmHdiLJFwrSajcTPZq38JzqcdsMbTfHM459N4qBAn45ltUMaWxD+qT4wM
	 rPrYf2fn9qOt/AIx0ePXZ7vv/U8S3XZH8gqY3TlNDknMSfSC4rhnkC4925uLwqvk08qfZ
	 JoUdFKUnXAy7eFiOemwYJd8xHqwPNrA/71xJ0nWPXI8vAe9GbOLkvNYmUgZ5BcALgjyQs
	 kxITzBZUDK7GXOd1HYIs3r9W0f4rJkQsBc0es8V+rYygaVkoi7emprXGEWqOesOW7HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2oLdLhr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3879F606A31F;
	Sun,  6 Dec 2026 22:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2oLdLhr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC29E1F0092B;
	Sun,  6 Dec 2026 22:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597725;
	bh=Gs3/J126PN5Mc7TcA59KDy2zc61v3ymYgRa8gMqB15k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=I2oLdLhr/tePMgG1H5HaCGNYW1G53/NiRYb5MwE0rKJxjk+xoiO7nIPIdZL0WIAFQ
	 +fVnIp6ifp+7eAm59mxM9ZzvgzoOcuDk1Q6SKXHRADD+ZI7LoMmArbhh9hOUV3hsGz
	 jVSUE9HmjEYQk1bMrjiNcOIubRr1uAMk/3uURUHlH7fDT4/iX345pndsexf449EnBc
	 6THA1EbgVDIWI+LFutZ9XWCcAEFGcYZbxRw8NPT3hTFkpN5zZvda97lgi0eLsufPU9
	 iTtmg46CFCEShusje/STtR5XNVK1TPC1Juoeb8qkZi9vE1s0VTyef2FmjL2/IZ1Q3C
	 mwZk46Ee7jCkw==
Date: Sun, 6 Dec 2026 22:55:10 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: Ihor Odainyi <pv4k@odayny.com>, Antoine Sidem <sidemantoine@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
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
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Message-ID: <20261206225510.5bda292a@jic23-hlaptop>
In-Reply-To: <20261204131619.5059-5-atharvatiwarilinuxdev@gmail.com>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
	<20261204131619.5059-5-atharvatiwarilinuxdev@gmail.com>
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

On Fri,  4 Dec 2026 08:12:44 -0500
Atharva Tiwari <atharvatiwarilinuxdev@gmail.com> wrote:

> Add a driver for the ambient light sensors, exposed through
> the standard IIO interface with left and right channels.
> 
> This replaces the light sensor support in applesmc.
> 
> Tested-by: Ihor Odainyi <pv4k@odayny.com>
> Tested-by: Antoine Sidem <sidemantoine@gmail.com>
> Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
> ---
Hi,

This had an RFC I think?  There should be a change log either
here (always my preference as focused on individual patches!) or
in the cover letter (which can work better if big changes spanning
lots of the series).


Otherwise this is looking good to me.  One suggestion inline
that we might be able to generalize the notifier devm stuff so
we don't need to keep open coding that!

> diff --git a/drivers/iio/light/macsmc-light.c b/drivers/iio/light/macsmc-light.c
> new file mode 100644
> index 000000000..12d88035a
> --- /dev/null
> +++ b/drivers/iio/light/macsmc-light.c


> +
> +static void macsmc_light_unregister_notifier(void *data)
> +{
> +	struct macsmc_light *drv = data;
> +
> +	blocking_notifier_chain_unregister(drv->smc->event_handlers,
> +					   &drv->nb);

See below.  Feels like this driver alone justifies a general solution!

> +}

> +
> +static int macsmc_light_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct iio_dev *indio_dev;
> +	struct macsmc_light *drv;
> +	struct apple_smc_key_info info;
> +	int ret;
> +
> +	indio_dev = devm_iio_device_alloc(dev, sizeof(*drv));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	drv = iio_priv(indio_dev);
> +	drv->smc = dev_get_drvdata(dev->parent);
> +
> +	ret = apple_smc_get_key_info(drv->smc, SMC_KEY(ALV0), &info);
> +	if (ret < 0)
> +		return -ENODEV;
> +
> +	if (info.size < 3 || info.size > 10)
> +		return -ENODEV;
> +
> +	drv->size = info.size;
> +	drv->single_sensor = info.size == 10;
> +	drv->indio_dev = indio_dev;
> +	drv->nb.notifier_call = macsmc_light_event;
> +	ret = blocking_notifier_chain_register(drv->smc->event_handlers, &drv->nb);

This turns up quite a bit with devm_ actions added to unregister it again.
Can we perhaps consider a standard devm_blocking_notifier_chain_register().
I would be a little more complex as it would need to allocate storage for
the two pointers needed to unregister but not too hard and there
are a lot of devres examples that do this to copy.

If that's for some reason not acceptable outside this driver you could
still have a local version.


> +	if (ret)
> +		return ret;
> +
> +	ret = devm_add_action_or_reset(dev, macsmc_light_unregister_notifier, drv);
> +	if (ret)
> +		return ret;

