Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393250;
	b=GFlIV5hlb/ADUyA61+uTKAAYiXv+KVY4yTa+5+qx+pimwBA+RHmZUaFJm7XUofHOSrc6
	 sBFNc1NzRV6ONt+iyaeXUYw+5PPOZdr+Zbl7GWRhsFDwkktOSKJqkN2pXiKXU6JLUkEvM
	 uXUtioBujmTbe3lC6cRY0AiLFAfdbpa747ERliTzeC+cQujHg6cCQmmK6K8XJl1j5la77
	 InurmeA5FjpphS1YuJiMOsrRqGYiw9va9TQAMH8bADkI2icOMXAEKbWyBxxgpTXERrezJ
	 LQn68MLHKy9+VXa1xp6QKA7+5RXW7EXENstVOF/GA1kZpZPBhNRcbOeEuKelZ9pJ+rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393250;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=bXS8ZG3CsgccHYp+aleXi8UuxJHt2086IEcnxqGDjKc=;
	b=N1LQNJkqxa+7YM6vGdZQeOP32/wyy85bwIE7pmh2TyHpE1Tm6tSuCEdQ7nrM3bTYU8NL
	 zAdx18Z20Jx2FDljFxOl5Tr4VHyusnVd841c3oBfe8WMjH90xJyFyF7JrUIOelQglXOmh
	 5/Vc8LzKHulVt63Uxs/ivLlPZnRVdvBX+tL+ftV26nzBBbQHkqnOQmcdaX5jv+h5Jiuah
	 0ox8notKBSUPRUu5aO2gIqdAiRY0jMEca4r4AagKN1vMqcU5gDMzBGn2StB0bOssW1rwu
	 2TgUscmh5o41afvEilRprHxquvoPlnX42j3G8Z5toVgoiGGQ+7RgygVzTlXzTdQ27Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avbwREq4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81AC6606A32C;
	Fri,  4 Dec 2026 14:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avbwREq4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69EFB1F000CE;
	Fri,  4 Dec 2026 14:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393250;
	bh=bXS8ZG3CsgccHYp+aleXi8UuxJHt2086IEcnxqGDjKc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=avbwREq4dSQnFiQ5UhM9wRrENKKzxO3wspn0BqZIMTzj5rqKs4koKmrozEq+SD9HF
	 lGrhcv6vli61tZfieCUCDccMSAJ2TceY2/7qGRTyvr92Apu9Q3W3UZrB49iwLZGO4z
	 8YrLwUkRKqUKXqJfZYp17nHt0UXvslnxtypqxyS+Ez22XymL2rQ8dt+AVJUASY0i0a
	 NwzGqJTtGGFFnk9nx/cKjPZIuK55Mt7eaTja2uPiZMq7x3mZNm4gmLCvpmg7KC92Lr
	 aWEFRGk9RFNsU1KZI61PJXg+pSaUc5sdxyhYXXKH2WxsK9OiHnhTM8kvXMOPrzScFj
	 qYsaTuPXq75KA==
Message-ID: <sashiko-outbox-249930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/14] leds: add support for macsmc kbl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atharva Tiwari" <atharvatiwarilinuxdev@gmail.com>
Cc: "Ihor Odainyi" <pv4k@odayny.com>, "Antoine Sidem" <sidemantoine@gmail.com>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org, "H.
 Peter Anvin" <hpa@zytor.com>, "Rafael J. Wysocki" <rafael@kernel.org>, "Len
 Brown" <lenb@kernel.org>, "Linus Walleij" <linusw@kernel.org>, "Bartosz
 Golaszewski" <brgl@kernel.org>, "Sven Peter" <sven@kernel.org>, "Janne
 Grunau" <j@jannau.net>, "Neal Gompa" <neal@gompa.dev>, "Guenter Roeck" <linux@roeck-us.net>, "Jonathan
 Cameron" <jic23@kernel.org>, "David Lechner" <dlechner@baylibre.com>,
 =?utf-8?b?TnVubyBTw6E=?= <nuno.sa@analog.com>, "Andy Shevchenko" <andy@kernel.org>, "Lee
 Jones" <lee@kernel.org>, "Pavel Machek" <pavel@kernel.org>, "Griffin
 Kroah-Hartman" <griffin@kroah.com>, "Hans de Goede" <hansg@kernel.org>,
 =?utf-8?b?SWxwbyBKw6RydmluZW4=?= <ilpo.jarvinen@linux.intel.com>, "Sebastian
 Reichel" <sre@kernel.org>, "Alexandre Belloni" <alexandre.belloni@bootlin.com>, "Wim
 Van Sebroeck" <wim@linux-watchdog.org>, "Jarkko Sakkinen" <jarkko@kernel.org>, "Mimi
 Zohar" <zohar@linux.ibm.com>, "Roberto Sassu" <roberto.sassu@huawei.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Snowberg" <eric.snowberg@oracle.com>, "Paul
 Moore" <paul@paul-moore.com>, "James Morris" <jmorris@namei.org>, "Serge E.
 Hallyn" <serge@hallyn.com>, linux-pci@vger.kernel.org, linux-gpio@vger.kernel.org, linux-hwmon@vger.kernel.org, linux-leds@vger.kernel.org, mfd@lists.linux.dev, linux-rtc@vger.kernel.org, linux-watchdog@vger.kernel.org, keyrings@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261204131619.5059-7-atharvatiwarilinuxdev@gmail.com>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-7-atharvatiwarilinuxdev@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 14:07:28 +0000
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] leds: macsmc: stale brightness cache races with async
  brightness_set_blocking
- [Medium] leds: macsmc: missing suspend handling races with resume and
  parent SMC PM
- [Medium] mfd: macsmc: apple_smc_key_exists() for LKSB stalls PIO probe
  for 1000 ms
- [Low] leds: macsmc: commit subject, changelog, and ddata naming
  convention issues
- [Low] leds: macsmc: macsmc_led_probe() sets internal led_classdev.dev
  field
--

commit 37d499b0477cc7b3e4f2a80df75efcdc8c547b85
Author: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>

> leds: add support for macsmc kbl
>
> Add a LED class driver to control the keyboard backlight.
>
> This replaces the keyboard backlight support in applesmc.
>
> Tested-by: Ihor Odainyi <pv4k@odayny.com>
> Tested-by: Antoine Sidem <sidemantoine@gmail.com>
> Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>

[Severity: Low]
This isn't a bug, but the commit subject does not follow the LEDs
subsystem convention ("leds: <driver>: <Capitalized description>", for
example "leds: macsmc: Add keyboard backlight driver") and uses the
unexplained abbreviation "kbl".

The commit message also omits the change in drivers/mfd/macsmc-core.c
that registers the macsmc-led MFD cell when SMC_KEY(LKSB) exists.

A few minor subsystem conventions: LED drivers typically name their
private data pointer ddata instead of drv and report probe errors with
dev_err_probe(), and MFD drivers prefer PLATFORM_DEVID_AUTO over literal
-1 in devm_mfd_add_devices().

> diff --git a/drivers/leds/leds-macsmc.c b/drivers/leds/leds-macsmc.c
> new file mode 100644
> index 0000000000000..095653765cc80
> --- /dev/null
> +++ b/drivers/leds/leds-macsmc.c

[ ... ]

> +static enum led_brightness macsmc_led_get_brightness(struct led_classdev=
 *cdev)
> +{
> +	struct macsmc_led *drv =3D container_of(cdev, struct macsmc_led, cdev);
> +
> +	return drv->brightness;
> +}
> +
> +static int macsmc_led_set_brightness(struct led_classdev *cdev, enum led=
_brightness value)
> +{
> +	struct macsmc_led *drv =3D container_of(cdev, struct macsmc_led, cdev);
> +	int ret;
> +
> +	ret =3D apple_smc_write_u16(drv->smc, SMC_KEY(LKSB), (u16) (value & 0xF=
F));
> +	if (ret < 0)
> +		return ret;
> +
> +	drv->brightness =3D value & 0xFF;
> +
> +	return 0;
> +}

[Severity: Medium]
Can macsmc_led_get_brightness() race with the asynchronous
brightness_set_blocking work and overwrite led_cdev->brightness with a
stale value?

When userspace writes a new brightness, brightness_store() updates
led_cdev->brightness synchronously, queues set_brightness_work on leds_wq,
and drops led_cdev->led_access.  A subsequent read of brightness then
calls led_update_brightness() -> macsmc_led_get_brightness() without any
lock shared with macsmc_led_set_brightness():

CPU0                              kworker (leds_wq)
brightness_store(new)
  led_cdev->brightness =3D new
  queue_work(set_brightness_work)
                                  set_brightness_delayed()
                                    macsmc_led_set_brightness(new)
                                      apple_smc_write_u16(LKSB, new)
brightness_show()
  led_update_brightness()
    macsmc_led_get_brightness()
      return drv->brightness  <-- stale read / data race
    led_cdev->brightness =3D old
                                      drv->brightness =3D new

Because set_brightness_delayed() does not update led_cdev->brightness
afterwards, led_cdev->brightness stays stuck at the stale value until
another read or write occurs, and the unlocked access to drv->brightness
is a data race.  Since SMC key LKSB is write-only (as in
drivers/hwmon/applesmc.c), leaving brightness_get NULL lets the LED core
report its synchronously maintained led_cdev->brightness.

[ ... ]

> +	drv->cdev.name =3D "smc::kbd_backlight";
> +	drv->cdev.max_brightness =3D 255;
> +	drv->cdev.brightness_get =3D macsmc_led_get_brightness;
> +	drv->cdev.brightness_set_blocking =3D macsmc_led_set_brightness;
> +	drv->cdev.dev =3D &pdev->dev;

[Severity: Low]
Should drv->cdev.dev =3D &pdev->dev be dropped?

led_classdev.dev is an internal field populated by
led_classdev_register_ext() with the newly created leds_class child
device and checked by led_classdev_unregister(); the parent device is
already passed to devm_led_classdev_register().

[ ... ]

> +static int macsmc_led_resume(struct device *dev)
> +{
> +	struct macsmc_led *drv =3D dev_get_drvdata(dev);
> +	int ret;
> +
> +	ret =3D apple_smc_write_u16(drv->smc, SMC_KEY(LKSB), (u16) (drv->bright=
ness));
> +	if (ret < 0)
> +		return ret;
> +
> +	return 0;
> +}
> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(macsmc_led_pm, NULL, macsmc_led_resume);

[Severity: Medium]
Does omitting suspend handling allow set_brightness_work to race with
parent SMC resume and with macsmc_led_resume()?

Because LED_CORE_SUSPENDRESUME is unset and macsmc_led_pm has no suspend
callback, set_brightness_work on the non-freezable leds_wq is never
quiesced across sleep.  An active trigger or pending brightness update
can issue an SMC write during suspend or early resume before
apple_smc_acpi_resume() re-enables NTOK; if that write times out,
macsmc-acpi clears interrupt_enabled to 0, preventing
apple_smc_acpi_resume() from re-enabling SMC interrupts until reboot.

In addition, macsmc_led_resume() reads drv->brightness without a lock
shared with macsmc_led_set_brightness():

CPU0 (resume)                     kworker (leds_wq)
macsmc_led_resume()
  reads old drv->brightness
                                  macsmc_led_set_brightness(new)
                                    apple_smc_write_u16(LKSB, new)
                                    drv->brightness =3D new
  apple_smc_write_u16(LKSB, old)  <-- overwrites newer brightness

Setting LED_CORE_SUSPENDRESUME in drv->cdev.flags and dropping
macsmc_led_resume(), macsmc_led_pm, and drv->brightness lets the LED
core set LED_SUSPENDED and flush set_brightness_work on suspend, then
restore brightness on resume.

> diff --git a/drivers/mfd/macsmc-core.c b/drivers/mfd/macsmc-core.c
> index 6567d2f1f8f53..bc4200f574bd5 100644
> --- a/drivers/mfd/macsmc-core.c
> +++ b/drivers/mfd/macsmc-core.c

[ ... ]

> @@ -179,6 +183,13 @@ int apple_smc_probe(struct device *dev, const struct=
 apple_smc_backend_ops *ops,
>  			if (ret < 0)
>  				return ret;
>  		}
> +
> +		if (apple_smc_key_exists(smc, SMC_KEY(LKSB))) {
> +			ret =3D devm_mfd_add_devices(dev, -1, apple_smc_acpi_led,
> +				ARRAY_SIZE(apple_smc_acpi_led), NULL, 0, NULL);
> +			if (ret < 0)
> +				return ret;
> +		}

[Severity: Medium]
Does probing SMC_KEY(LKSB) via apple_smc_key_exists() stall boot for a
full second on PIO-based Intel Macs without a keyboard backlight?

On PIO Macs (such as desktop iMac, Mac Mini, or Mac Pro models),
apple_smc_key_exists() calls apple_smc_get_key_info() ->
apple_smc_acpi_port_read(), which has no error-status check and only
returns an error when apple_smc_acpi_port_wait() hits the 1000 ms
SMC_TIMEOUT_MS timeout.  Legacy drivers/hwmon/applesmc.c avoids this
stall in applesmc_has_key() by binary-searching valid key indices
instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204131619.5059=
-1-atharvatiwarilinuxdev@gmail.com?part=3D6
