Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390479;
	b=yC7tLSXWqRIpGXKtQCCbUoKuSSyAty74IDbJuZIu31P0v6gglLsIkQkLmN2PFJ6Pdj/1
	 cgorMiRUfTl5aJozXIi+jPmffkaWZ0PW0+AsU01ndwkJupH4Ngw1XNlmBX1GwS+Ok/qm5
	 iRV3rXsvM3JSY6l64AozpkChCXved4IBeZ0zUgBv8o5/LhqepZWZ6X0JOxSz1V5rqSAr9
	 sdgUetjcHFne1ptYgetNDcI+SI7psuucjJgtu23tRWqb/Omj0cM0yI9TPfMKEUnclBfLN
	 XjXQ4+jWkTu/xvt+KuS26w+9+BUoUfXbGQHZrpHZfH7y4jTCv5P4o+4pQwe7ykpzQ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NxWvK4XoWbZWlXWs22CEO6Q1z+hsLh6EL9T8ozniqfE=;
	b=ynXy0MA4fUfSVianLxO6JIdA/Bsag+hVxsBlZsWYkVQh6lOmks34to1heR1kVQSmYvXW
	 kbHbw7o1u/DSAd8gxw9Y7rsHngUCJ4xlmHUrnFM4qOCC19ernZ6hW12ZDeZ/k3Qj7nTPp
	 UF9MMNxsS+XMfYm+VPn/fB0IyIdVxYxHb+LKu2hx3Bx5ziTI5qN+GpD7P5A0hek7mU3wY
	 PcFOKRLgc+wG1kaMzuIhjG3gAz5uURpHhP8XNTQ9vh3MYy7W6mkAJXDde+rppRU5RKbN7
	 M+kTjKUYtYwRV3btbCMgKvr52Fxn9DF8soST/LA+/Nau58NP2fgvinoT6cAqLrRXh9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqjWrZof;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5451D606A682
	for <keyrings@vger.kernel.org>; Fri,  4 Dec 2026 13:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5451D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqjWrZof
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3874cf36e63so1221009eec.0
        for <keyrings@vger.kernel.org>; Fri, 04 Dec 2026 05:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390477; x=1796995277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NxWvK4XoWbZWlXWs22CEO6Q1z+hsLh6EL9T8ozniqfE=;
        b=ZqjWrZof/yv2PpNZLVOW11wgKTSVta+PraUf0OKlVxSrKsy1iwBwBkly+djr1qYcuf
         d/JrYgKHbrX+JimEHXRKl/5rGUvK81e9RL88pwQyT1xxFHbJf3QCQ/5xujnDo0VbqDms
         p0+H/e2UNGv9WbLYYtvEgzQa9WJlQ3jkNwzPeCuLizTD3yXiTHxOT38LbPVTlZITN1/o
         x9hacn5QhN+nSVlvj1Olfp0YvxOhP2TQaDT9gUSwwqxC7Grk7BxrO25n5r63m/UkTdYS
         5CX09/zWghVKCKo0ZXTpQHIA/gJ3NEIib9VhRmT5blU8EfrkUOasO4Avs2XGPWX776BD
         v29A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390477; x=1796995277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NxWvK4XoWbZWlXWs22CEO6Q1z+hsLh6EL9T8ozniqfE=;
        b=pVAFq2t3p/10ScFmLbWXUftIYP4XmC/4KVokdv3gJ7XqsoMLRnkJ+4CuGWk292ryEx
         irK7cpQMIUgf/PxbbCsYb5ls9GNHknPzOPOt7qdNN1/WBrPwE6gBKlufZXBlgsR2foHe
         iQTohHSMXaTLDt/+VcKYP4wftNaymNHgnBmrkCQV8S2pfHfE8p75HFk/HvpRpOnJDe2e
         pgr2/Y+cdOqylFckF2Hlbvym5tc9fbXUoTvjmNS55xTfu1gujpSIvYB5lsrNO42XNhAJ
         WpcfFiEJ4Ree/09ZFGC+30DFmDJhkQjQyTkXYV4Wy2us1vagInixkQ+OrMJBLZHCEKfD
         cqWg==
X-Forwarded-Encrypted: i=1; AL+hErF3CWvH6MyQZJ1NRLV8Lr0AgTb7Co1zFBHuB85gGn42xXFlq/Ej23FVr5dWGtkcpnmJ3z+Fhgjh8Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9VgsPgTpxoFfNsiCU//pQrL2zbqIUOcrPkDJowqOyGZnMpSKwY
	ZtmUXGZLiM+fqYpmsakGPsguBu7b7IiM7+7syPpXzslEFNazNnrBDvk=
X-Gm-Gg: AZFdTZee8Xik6bFuZINvAM/Y0k/YpfZa8XRhu29B6mpGrCnt+mhjfe6NNgRWidSJMPa
	DYKmvrL06dYmFOqTJhZ/YgZ9Y/jUU7Fd8/UjOlYSJDzeA8LRWqoPOpBS8UTRwYZgUuv+pbuTmQy
	UePXhetJNiai5RXeMwf6N7tL6T7AFY7G8aIuPQdpfpFBZ8hJDKg2XGioMwhh54DnaPaN9zxFrzh
	fawSrzVMcFWBUMKksqVOFgd5yWYr0VDP2orWxVDkYL8Q2RM6rbr2fYTlyRyVq7b5VN+iNvCWMx5
	9v8yI3E8fY8ywxlyWuWFcHYBiCH4FlFlVY+QRZIoNpezd9mAUrUTGECg99Cnbaazs8DRv4yC/9N
	ukI7Xf3vNrsmWabNRjIvyXpeJjJJq+Giv3hz/z2W75lv7nW4dKIqqrxnYixuzA29XSy2Kqbd1Ac
	11Mlv95SETRryg7HnNAVgXDiaacNKmBYnrNCF3cClv2y3qcUwV40pcxxKfDqFTuM7POwcW3YrAt
	zJZsEv1yuPFdsL/+OHyuQk9VUn2HZFd4NJopP3IcRqNsCMtzadrqHPosI9n6TqM1pdlBBtnEpBe
	YpbD/P1AjiNvfSjDquinK+V8x1Y4Zf/Gy4ccJL7Lp4ZVAGxfVNQAJsqN0CPMVV4=
X-Received: by 2002:a05:7300:3aa5:b0:386:a728:6c11 with SMTP id 5a478bee46e88-3875211c357mr2104898eec.17.1796390477298;
        Fri, 04 Dec 2026 05:21:17 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.21.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:21:16 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Ihor Odainyi <pv4k@odayny.com>,
	Antoine Sidem <sidemantoine@gmail.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sebastian Reichel <sre@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-leds@vger.kernel.org,
	mfd@lists.linux.dev,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 06/14] leds: add support for macsmc kbl
Date: Fri,  4 Dec 2026 08:12:46 -0500
Message-ID: <20261204131619.5059-7-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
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

Add a LED class driver to control the keyboard backlight.

This replaces the keyboard backlight support in applesmc.

Tested-by: Ihor Odainyi <pv4k@odayny.com>
Tested-by: Antoine Sidem <sidemantoine@gmail.com>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 drivers/leds/Kconfig       | 11 +++++
 drivers/leds/Makefile      |  1 +
 drivers/leds/leds-macsmc.c | 91 ++++++++++++++++++++++++++++++++++++++
 drivers/mfd/macsmc-core.c  | 11 +++++
 4 files changed, 114 insertions(+)
 create mode 100644 drivers/leds/leds-macsmc.c

diff --git a/drivers/leds/Kconfig b/drivers/leds/Kconfig
index 7ec2c8d78..30cd64d41 100644
--- a/drivers/leds/Kconfig
+++ b/drivers/leds/Kconfig
@@ -729,6 +729,17 @@ config LEDS_ADP5520
 	  To compile this driver as a module, choose M here: the module will
 	  be called leds-adp5520.
 
+config LEDS_MACSMC
+	tristate "Keyboard Backlight support for Intel-Macs"
+	depends on LEDS_CLASS
+	depends on MACSMC_ACPI
+	help
+	  This option enables support for the Keyboard backlight in
+	  Intel-Macs using macsmc.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called leds-macsmc.
+
 config LEDS_MAX5970
 	tristate "LED Support for Maxim 5970"
 	depends on LEDS_CLASS
diff --git a/drivers/leds/Makefile b/drivers/leds/Makefile
index 4d4b08915..1ef8b970d 100644
--- a/drivers/leds/Makefile
+++ b/drivers/leds/Makefile
@@ -63,6 +63,7 @@ obj-$(CONFIG_LEDS_LP8864)		+= leds-lp8864.o
 obj-$(CONFIG_LEDS_LT3593)		+= leds-lt3593.o
 obj-$(CONFIG_LEDS_LTC3208)		+= leds-ltc3208.o
 obj-$(CONFIG_LEDS_LTC3220)		+= leds-ltc3220.o
+obj-$(CONFIG_LEDS_MACSMC)		+= leds-macsmc.o
 obj-$(CONFIG_LEDS_MAX5970)		+= leds-max5970.o
 obj-$(CONFIG_LEDS_MAX77650)		+= leds-max77650.o
 obj-$(CONFIG_LEDS_MAX77705)		+= leds-max77705.o
diff --git a/drivers/leds/leds-macsmc.c b/drivers/leds/leds-macsmc.c
new file mode 100644
index 000000000..095653765
--- /dev/null
+++ b/drivers/leds/leds-macsmc.c
@@ -0,0 +1,91 @@
+// SPDX-License-Identifier: GPL-2.0 OR MIT
+/*
+ * Apple SMC Keyboard backlight driver
+ *
+ * Copyright (C) 2026 Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
+ *
+ * Based on drivers/hwmon/applesmc.c
+ * Copyright (C) 2007 Nicolas Boichat <nicolas@boichat.ch>
+ * Copyright (C) 2010 Henrik Rydberg <rydberg@euromail.se>
+ *
+ */
+
+#include <linux/leds.h>
+#include <linux/mfd/macsmc.h>
+#include <linux/platform_device.h>
+
+struct macsmc_led {
+	struct led_classdev cdev;
+	struct apple_smc *smc;
+	u8 brightness;
+};
+
+static enum led_brightness macsmc_led_get_brightness(struct led_classdev *cdev)
+{
+	struct macsmc_led *drv = container_of(cdev, struct macsmc_led, cdev);
+
+	return drv->brightness;
+}
+
+static int macsmc_led_set_brightness(struct led_classdev *cdev, enum led_brightness value)
+{
+	struct macsmc_led *drv = container_of(cdev, struct macsmc_led, cdev);
+	int ret;
+
+	ret = apple_smc_write_u16(drv->smc, SMC_KEY(LKSB), (u16) (value & 0xFF));
+	if (ret < 0)
+		return ret;
+
+	drv->brightness = value & 0xFF;
+
+	return 0;
+}
+
+static int macsmc_led_probe(struct platform_device *pdev)
+{
+	struct macsmc_led *drv;
+
+	drv = devm_kzalloc(&pdev->dev, sizeof(*drv), GFP_KERNEL);
+	if (!drv)
+		return -ENOMEM;
+
+	drv->smc = dev_get_drvdata(pdev->dev.parent);
+
+	drv->cdev.name = "smc::kbd_backlight";
+	drv->cdev.max_brightness = 255;
+	drv->cdev.brightness_get = macsmc_led_get_brightness;
+	drv->cdev.brightness_set_blocking = macsmc_led_set_brightness;
+	drv->cdev.dev = &pdev->dev;
+
+	platform_set_drvdata(pdev, drv);
+
+	return devm_led_classdev_register(&pdev->dev, &drv->cdev);
+}
+
+static int macsmc_led_resume(struct device *dev)
+{
+	struct macsmc_led *drv = dev_get_drvdata(dev);
+	int ret;
+
+	ret = apple_smc_write_u16(drv->smc, SMC_KEY(LKSB), (u16) (drv->brightness));
+	if (ret < 0)
+		return ret;
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(macsmc_led_pm, NULL, macsmc_led_resume);
+
+static struct platform_driver macsmc_led_driver = {
+	.probe = macsmc_led_probe,
+	.driver = {
+		.name = "macsmc-led",
+		.pm = pm_sleep_ptr(&macsmc_led_pm),
+	},
+};
+module_platform_driver(macsmc_led_driver);
+
+MODULE_AUTHOR("Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>");
+MODULE_DESCRIPTION("LED keyboard backlight driver for Intel-macs using macsmc");
+MODULE_LICENSE("Dual MIT/GPL");
+MODULE_ALIAS("platform:macsmc-led");
diff --git a/drivers/mfd/macsmc-core.c b/drivers/mfd/macsmc-core.c
index 6567d2f1f..bc4200f57 100644
--- a/drivers/mfd/macsmc-core.c
+++ b/drivers/mfd/macsmc-core.c
@@ -33,6 +33,10 @@ static const struct mfd_cell apple_smc_acpi_common[] = {
 	MFD_CELL_NAME("macsmc-power"),
 };
 
+static const struct mfd_cell apple_smc_acpi_led[] = {
+	MFD_CELL_NAME("macsmc-led"),
+};
+
 static const struct mfd_cell apple_smc_acpi_light[] = {
 	MFD_CELL_NAME("macsmc-light"),
 };
@@ -179,6 +183,13 @@ int apple_smc_probe(struct device *dev, const struct apple_smc_backend_ops *ops,
 			if (ret < 0)
 				return ret;
 		}
+
+		if (apple_smc_key_exists(smc, SMC_KEY(LKSB))) {
+			ret = devm_mfd_add_devices(dev, -1, apple_smc_acpi_led,
+				ARRAY_SIZE(apple_smc_acpi_led), NULL, 0, NULL);
+			if (ret < 0)
+				return ret;
+		}
 	} else
 		ret = devm_mfd_add_devices(dev, -1, apple_smc_rtkit_devs,
 			ARRAY_SIZE(apple_smc_rtkit_devs), NULL, 0, NULL);
-- 
2.55.0

