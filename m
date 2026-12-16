Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426818;
	b=P4aE4RanDTqIvMJBEtmkCKIii1rT1jXp/jeXzFeiT1Bq1ZHWMvypUwVmjAT8iiH7chD2
	 xgwkBqtGPxzF/3sGt4UVDdLAXVRNMdxufacakDMeBPNZguTPRBGBnmLKEpDRhPSXqdW/f
	 o9H8oScXUNRCbtZH2Cz0X7V70Q0Yjd8v0Xp//zaUSiLtWvZt8M5PKwNDL0mlNWf1vyngz
	 54NCuPDznzdzGOsd4vWQXgJWRWt3YO19cKkksxfDVtmBeHxTP0EftSlGawrJhTT1OVHiL
	 lchH5mRl8traF2ieiPmIEMgtmXsyB5qraL7T1+eqPHAbqmHktyU5nQ0BLaBcKD9vQxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426818;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=y4R3366U6w1cISQI12zi+/Vp+mSr9ffpFYFXDJqzqgk=;
	b=g2xDhMxyH5+7o8bhG9XDrD3Y3qL2undP9H9oo+4kAj0dqejghfLyBrq85P+tPCRSkjl9
	 FWP4Dl2eHOwormTLBO1w2Di8UGee89BLAq+2hjs2geIh9GjWu4Ad+hZoS8JR4Ji1O0/Rr
	 ZgirScYLTPgWUhyVp4n0p3Z8Iz0/6szA+BwdSWi3Ppx/7O9iaiF2Uoz9FheGsTQwWu6Ho
	 ET/njc0SHiYyM5HA3ue5rE370A4JICoT0Ec87Oqhm1h49zzldn5uKb15IkiyvhBKJf5Mq
	 S0cDovKh6EykDPtLUSl2kr4DvaCWqXKovJjaca6c0FnjJZtp7vaUtRncy20vDSsaNAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcuZJfot;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64122606A32D;
	Wed, 16 Dec 2026 13:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HcuZJfot
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97FAA1F00936;
	Wed, 16 Dec 2026 13:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426817;
	bh=y4R3366U6w1cISQI12zi+/Vp+mSr9ffpFYFXDJqzqgk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HcuZJfotq3W6EGNafS3kXEu4Ztj4OqYkBIOleB6WAoOwMN9e2n39Y1K9fqIrb74w4
	 Iao0UAYLBY28Z8CA84A5GsbeBCBdHYrsxhjEvfRHrvBNnHBnjM4G9FAw3DyaPPW2b1
	 Gi/iPUz3/dWqaoVZE+fWKbv5GjS2Gsr9KI0K187/5IxyxhSJkXkQn+qaw4GqMIi7wy
	 wa2Cj735hzW8SWiVJGiMCvS15NrOq6UHXXaeCE6RfUn5gBH4jo+3bOFXTDwfuFw9uB
	 Goy8KF/kawnQe2chTb/K7RJZYO1jFCJ8cEwg777WCRAzMUbOoTnVWHmkArDIrbRV6Z
	 C4WUBfEOxvIPQ==
Date: Wed, 16 Dec 2026 13:13:25 +0000
From: Lee Jones <lee@kernel.org>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: Ihor Odainyi <pv4k@odayny.com>, Antoine Sidem <sidemantoine@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>, linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org, asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org, linux-leds@vger.kernel.org,
	mfd@lists.linux.dev, platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org, linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org, linux-security-module@vger.kernel.org
Subject: Re: [PATCH 06/14] leds: add support for macsmc kbl
Message-ID: <179681566585.43862.9041056175331497097@kernel.org>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-7-atharvatiwarilinuxdev@gmail.com>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204131619.5059-7-atharvatiwarilinuxdev@gmail.com>

Please review, explain or fix the Sashiko review(s).
If this is a set, this request includes the other patches too.

> Add a LED class driver to control the keyboard backlight.
>
> This replaces the keyboard backlight support in applesmc.
>
> Tested-by: Ihor Odainyi <pv4k@odayny.com>
> Tested-by: Antoine Sidem <sidemantoine@gmail.com>
> Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
> ---
>  drivers/leds/Kconfig       | 11 +++++
>  drivers/leds/Makefile      |  1 +
>  drivers/leds/leds-macsmc.c | 91 ++++++++++++++++++++++++++++++++++++++
>  drivers/mfd/macsmc-core.c  | 11 +++++
>  4 files changed, 114 insertions(+)
>  create mode 100644 drivers/leds/leds-macsmc.c
>
> diff --git a/drivers/leds/Kconfig b/drivers/leds/Kconfig
> index 7ec2c8d78..30cd64d41 100644
> --- a/drivers/leds/Kconfig
> +++ b/drivers/leds/Kconfig
> @@ -729,6 +729,17 @@ config LEDS_ADP5520
>  	  To compile this driver as a module, choose M here: the module will
>  	  be called leds-adp5520.
>
> +config LEDS_MACSMC
> +	tristate "Keyboard Backlight support for Intel-Macs"
> +	depends on LEDS_CLASS
> +	depends on MACSMC_ACPI
> +	help
> +	  This option enables support for the Keyboard backlight in
> +	  Intel-Macs using macsmc.
> +
> +	  To compile this driver as a module, choose M here: the module will
> +	  be called leds-macsmc.
> +
>  config LEDS_MAX5970
>  	tristate "LED Support for Maxim 5970"
>  	depends on LEDS_CLASS
> diff --git a/drivers/leds/Makefile b/drivers/leds/Makefile
> index 4d4b08915..1ef8b970d 100644
> --- a/drivers/leds/Makefile
> +++ b/drivers/leds/Makefile
> @@ -63,6 +63,7 @@ obj-$(CONFIG_LEDS_LP8864)		+= leds-lp8864.o
>  obj-$(CONFIG_LEDS_LT3593)		+= leds-lt3593.o
>  obj-$(CONFIG_LEDS_LTC3208)		+= leds-ltc3208.o
>  obj-$(CONFIG_LEDS_LTC3220)		+= leds-ltc3220.o
> +obj-$(CONFIG_LEDS_MACSMC)		+= leds-macsmc.o
>  obj-$(CONFIG_LEDS_MAX5970)		+= leds-max5970.o
>  obj-$(CONFIG_LEDS_MAX77650)		+= leds-max77650.o
>  obj-$(CONFIG_LEDS_MAX77705)		+= leds-max77705.o
> diff --git a/drivers/leds/leds-macsmc.c b/drivers/leds/leds-macsmc.c
> new file mode 100644
> index 000000000..095653765
> --- /dev/null
> +++ b/drivers/leds/leds-macsmc.c
> @@ -0,0 +1,91 @@
> +// SPDX-License-Identifier: GPL-2.0 OR MIT
> +/*
> + * Apple SMC Keyboard backlight driver
> + *
> + * Copyright (C) 2026 Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
> + *
> + * Based on drivers/hwmon/applesmc.c
> + * Copyright (C) 2007 Nicolas Boichat <nicolas@boichat.ch>
> + * Copyright (C) 2010 Henrik Rydberg <rydberg@euromail.se>

Most new drivers have origins in others.

This is not generally required.

> + */
> +
> +#include <linux/leds.h>
> +#include <linux/mfd/macsmc.h>
> +#include <linux/platform_device.h>
> +
> +struct macsmc_led {
> +	struct led_classdev cdev;
> +	struct apple_smc *smc;
> +	u8 brightness;
> +};

The LED core already maintains 'cdev->brightness' and uses it as the
default when 'brightness_get' is not provided.  Can we drop this field
and macsmc_led_get_brightness() completely?

> +
> +static enum led_brightness macsmc_led_get_brightness(struct led_classdev *cdev)
> +{
> +	struct macsmc_led *drv = container_of(cdev, struct macsmc_led, cdev);
> +
> +	return drv->brightness;
> +}
> +
> +static int macsmc_led_set_brightness(struct led_classdev *cdev, enum led_brightness value)
> +{
> +	struct macsmc_led *drv = container_of(cdev, struct macsmc_led, cdev);
> +	int ret;
> +
> +	ret = apple_smc_write_u16(drv->smc, SMC_KEY(LKSB), (u16) (value & 0xFF));
> +	if (ret < 0)
> +		return ret;
> +
> +	drv->brightness = value & 0xFF;
> +
> +	return 0;
> +}

Since 'max_brightness' is 255, 'value' will never exceed 0xFF.  With
'drv->brightness' removed, this can simply be:

    return apple_smc_write_u16(drv->smc, SMC_KEY(LKSB), value);

> +
> +static int macsmc_led_probe(struct platform_device *pdev)
> +{
> +	struct macsmc_led *drv;

This should be called ddata or led everywhere, depending on what it is.

It looks like it's per-led to me, so 'led' is fine.

> +	drv = devm_kzalloc(&pdev->dev, sizeof(*drv), GFP_KERNEL);
> +	if (!drv)
> +		return -ENOMEM;
> +
> +	drv->smc = dev_get_drvdata(pdev->dev.parent);
> +
> +	drv->cdev.name = "smc::kbd_backlight";
> +	drv->cdev.max_brightness = 255;
> +	drv->cdev.brightness_get = macsmc_led_get_brightness;
> +	drv->cdev.brightness_set_blocking = macsmc_led_set_brightness;
> +	drv->cdev.dev = &pdev->dev;

devm_led_classdev_register() allocates and sets 'cdev.dev' internally.
Setting it here will just be overwritten.  Also, could you set
'LED_CORE_SUSPENDRESUME' in 'cdev.flags' so the LED core handles suspend
and resume for you, allowing you to drop macsmc_led_resume() and
'macsmc_led_pm'?

> +
> +	platform_set_drvdata(pdev, drv);

Ah so 'drv' isn't per-led?  In which case it should be ddata.

> +
> +	return devm_led_classdev_register(&pdev->dev, &drv->cdev);
> +}
> +
> +static int macsmc_led_resume(struct device *dev)
> +{
> +	struct macsmc_led *drv = dev_get_drvdata(dev);
> +	int ret;
> +
> +	ret = apple_smc_write_u16(drv->smc, SMC_KEY(LKSB), (u16) (drv->brightness));
> +	if (ret < 0)
> +		return ret;
> +
> +	return 0;
> +}
> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(macsmc_led_pm, NULL, macsmc_led_resume);
> +
> +static struct platform_driver macsmc_led_driver = {
> +	.probe = macsmc_led_probe,
> +	.driver = {
> +		.name = "macsmc-led",
> +		.pm = pm_sleep_ptr(&macsmc_led_pm),
> +	},
> +};
> +module_platform_driver(macsmc_led_driver);
> +
> +MODULE_AUTHOR("Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>");
> +MODULE_DESCRIPTION("LED keyboard backlight driver for Intel-macs using macsmc");
> +MODULE_LICENSE("Dual MIT/GPL");
> +MODULE_ALIAS("platform:macsmc-led");
> diff --git a/drivers/mfd/macsmc-core.c b/drivers/mfd/macsmc-core.c
> index 6567d2f1f..bc4200f57 100644
> --- a/drivers/mfd/macsmc-core.c
> +++ b/drivers/mfd/macsmc-core.c

This does not belong in this patch. Please break it out.

> @@ -33,6 +33,10 @@ static const struct mfd_cell apple_smc_acpi_common[] = {
>  	MFD_CELL_NAME("macsmc-power"),
>  };
>
> +static const struct mfd_cell apple_smc_acpi_led[] = {
> +	MFD_CELL_NAME("macsmc-led"),
> +};
> +
>  static const struct mfd_cell apple_smc_acpi_light[] = {
>  	MFD_CELL_NAME("macsmc-light"),
>  };
> @@ -179,6 +183,13 @@ int apple_smc_probe(struct device *dev, const struct apple_smc_backend_ops *ops,
>  			if (ret < 0)
>  				return ret;
>  		}
> +
> +		if (apple_smc_key_exists(smc, SMC_KEY(LKSB))) {
> +			ret = devm_mfd_add_devices(dev, -1, apple_smc_acpi_led,
> +				ARRAY_SIZE(apple_smc_acpi_led), NULL, 0, NULL);

Please use 'PLATFORM_DEVID_NONE' instead of magic '-1'.

> +			if (ret < 0)

if (ret)

> +				return ret;
> +		}
>  	} else
>  		ret = devm_mfd_add_devices(dev, -1, apple_smc_rtkit_devs,
>  			ARRAY_SIZE(apple_smc_rtkit_devs), NULL, 0, NULL);
> -- 
> 2.55.0
>
>

-- 
Lee Jones
