Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390619;
	b=DGJ62Yomx72/lhvXb/1dq1rRYc2YI4SckfkN4DS+cxS/xmQsW+sBxXstPWIdEeqeBYjE
	 KYzYaKOkK3onf34gr+6YOWK411ZHDoIxi7ZvJvEwhu5KCkKBAi9gPFqqmsZ/TrDWfm8LR
	 1E2q6YZfF1Xf/WWwZg/20GU748THF2VEcejZ7e9I4Fga8SWPJf8SdUZ+9IfxUgfI2iBkG
	 NLKuDXAzxRaY0tRAAqNmWmO7xNcacZAfEGoRML+KPQd6gzkZKJOC8+jvFr2nvzJksaPdN
	 E3OhhrdC/CGgv6/yJxNQgAaoTENQd30qdT9Vnxqh73McAU6+PklXplKhsXjO197wftg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
	b=UzqrDEMn58lLgCbXJYKciPSRCzA8dYqBk3Fm/AQjFXZOpl1jp4YdiNnbsZYLVug6YTKS
	 z110EX+kCT2a1DaL6zyg7ynGgoZ+OdCSZi5qu4u8/JAKVMMnbTHBOOMB9TEXnItcFVgCn
	 voB4WtoMj+oBooM7Gux853MIta8h5lbgguKF49eFURiSwZ/9w1OWPrF4bVy7WN2xoWGqQ
	 VypqOiFMwLYu5LjBJ+CZlACejBKaPw/zrhgUKcDQK0EBIKItYV9rYLH0yD8AV7Y2J2/PS
	 WpUNofvkn6Hsuc92d5zdafr1gq+XhGTsXNIgXT2pGatKkZfBjmj6XA76Rh5lriyH2Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mulYNQ8p;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4B1606A32D
	for <keyrings@vger.kernel.org>; Fri,  4 Dec 2026 13:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B4B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mulYNQ8p
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so948467eec.1
        for <keyrings@vger.kernel.org>; Fri, 04 Dec 2026 05:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390618; x=1796995418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
        b=mulYNQ8pVOqzVA5Z46vGVjv3SyebkN8yEHCM/h7Mnf+p+AJZZCQt0FrNDOF7ZtGYpx
         w/f7Bnz1mt1AdnZXFqp9mNWXTTiFdcS14Wt88UGZOcIUu0HZ8RDHLxkySdSWmNISa9Nl
         7sGNNX6gcI1C2o7qk34dr6pIGHzcEtY+6WOz3SpjK6VzLFUrZX24lWTL7eZ7kRHTlRB3
         yMjXFVx5Y6n8TN54e4H47suQvqQfFnP+tsw13Q2XzEj8XbBlKvPy7Q9Q2atCL17MMIMR
         EkBZgtGYBTD4uTzyqGv/SvQFKHAbY9G5Lwg268bJgSV/DxT5xvVx6gfrXQ5E/T+WlZAy
         6Rjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390618; x=1796995418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IkeFCtwnfhNM5EymTuVBGG3a/MDf9STnKLA05cZaRqM=;
        b=eysZQ4/BZXh7vU5TXDQ7wcJm1jtasg4qw475poz3/CWxAaGekJzRCEZq5eJHRnMoOY
         D1nACUkvtL+m/xXLuI/UNVPxWNJWI4AaDNfpagxD7CUO4JPUKP/DBOa6YAa3+Rj+G4ac
         Z7LIyyaWxEhexM/kIV/LfPKS/sngMxvSZKUoIfMotJ8v25qDStw2L8IKlthsZD2DwkEW
         ccQjMLcSNYT9T05OzuCJfKspFosL0SpkqifbH6I+VJ/Z3hI4B7PpzrDmcy2npYMF1OzP
         9RSAfKpEF2Hl9Uqh7wvqsKuXazEHxDfGdm2nfxBsE4Xc5/3SL8pyTEOS+POGZ4QCoDGj
         vHQg==
X-Forwarded-Encrypted: i=1; AL+hErGaVKzqzTNPuH6Re7q9MnjjTl8MBVXxdbdYWAU8fvgJhPXOANyShQF5UYl2enA4bf7tyNIuFXOaYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGurb8Y+ZQAcyGTKMKNEbN9fN4qOMDUc/WRaaagsYGjPPPPM8aU
	4SwISIcJpRrIyI4RiVl8uw36b59BVkAscc7pYOC3WxmSt+tZ46xVvEo=
X-Gm-Gg: AZFdTZd69goBJA5ys9PvFehDBoBal/3dEb3/2Pg1xi93u13kTS7fhsaAei+tWwbQc0k
	gyJB+E/uxXpy9PKYbBOlWGqWUfKMREvFZ/JE18HQG38nCpvEZ6LOx3ajlM53Xrll5Ut0CB28kws
	ymihPs9D4005dS2eUs54a1q6GwJYlj8gjamt9md/DjmLI+94EFtEIrdPbWhFABZtK+QHV1R9+lC
	UyaGffMlb6h9erZA5QFsUYVAV+uuaeFojlbwv4AJgCbuP1OrOrntO0Q5kVLGs0eJnlAorz8h+5c
	zS+ogmsyDUPR5HGhhuHMfHk8aOJNR72NoiW4kVmckp+NIs+8+Csnjbk+DoXM55HeHLfHXPczK6P
	nkHppkY1Kw+DTON71dzsOvZ0zdoUW2MYtnGZf4vkoMQkbjmEUXi8ww/BNLoUXKwjZ4T6fC1NEq8
	oTG6pEac2HA9tJUhswc1P8BfrPO9PrQrMBbU81hWKQroXe2BGibh+21tigwaRoCXcYB7Obra3HQ
	GOLcrNK/JmGuTz85QOrX9HPl35IiRqNcJo6AI3g1qwgiYFUcbJDS8+t+6FqpesF+I/adzfTFzWC
	oVBlAv3Iihbd/xhfDEKYu7A7OzcPQym7yrNji1KtE8hY4nN0spt25a8CIJHdew==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr2770245eec.2.1796390618185;
        Fri, 04 Dec 2026 05:23:38 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm7152700eec.16.2026.12.04.05.23.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:23:37 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: 
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
	Ihor Odainyi <pv4k@odayny.com>,
	Antoine Sidem <sidemantoine@gmail.com>,
	Aditya Garg <aditya.garg@linux.dev>,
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
Subject: [PATCH 11/14] acpi: disable battery and adapter for x86 apple machines
Date: Fri,  4 Dec 2026 08:12:51 -0500
Message-ID: <20261204131619.5059-12-atharvatiwarilinuxdev@gmail.com>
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

When macsmc-power is enabled on an Intel Mac, skip acpi-sbs
and the ACPI battery and adapter drivers, since macsmc-power
now provides them. This avoids duplicate devices.

Tested-by: Ihor Odainyi <pv4k@odayny.com>
Tested-by: Antoine Sidem <sidemantoine@gmail.com>
Tested-by: Aditya Garg <aditya.garg@linux.dev>
Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
---
 drivers/acpi/sbs.c       | 5 ++++-
 drivers/acpi/x86/utils.c | 5 +++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/sbs.c b/drivers/acpi/sbs.c
index f10bbf13c..368bcae72 100644
--- a/drivers/acpi/sbs.c
+++ b/drivers/acpi/sbs.c
@@ -634,6 +634,10 @@ static int acpi_sbs_probe(struct platform_device *pdev)
 	int result = 0;
 	int id;
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
+		return -ENODEV;
+
 	device = ACPI_COMPANION(&pdev->dev);
 	if (!device)
 		return -ENODEV;
@@ -664,7 +668,6 @@ static int acpi_sbs_probe(struct platform_device *pdev)
 					acpi_battery_add(sbs, id);
 		}
 	}
-
 	if (!sbs->manager_present)
 		acpi_battery_add(sbs, 0);
 
diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
index 418951639..2c54c0f67 100644
--- a/drivers/acpi/x86/utils.c
+++ b/drivers/acpi/x86/utils.c
@@ -14,6 +14,7 @@
 #include <linux/dmi.h>
 #include <linux/pci.h>
 #include <linux/platform_device.h>
+#include <linux/platform_data/x86/apple.h>
 #include <asm/cpu_device_id.h>
 #include <asm/intel-family.h>
 #include "../internal.h"
@@ -608,6 +609,10 @@ bool acpi_quirk_skip_acpi_ac_and_battery(void)
 	long quirks = 0;
 	int i;
 
+	if (IS_ENABLED(CONFIG_MACSMC_ACPI) &&
+			IS_ENABLED(CONFIG_MACSMC_POWER) && x86_apple_machine)
+		return true;
+
 	dmi_id = dmi_first_match(acpi_quirk_skip_dmi_ids);
 	if (dmi_id)
 		quirks = (unsigned long)dmi_id->driver_data;
-- 
2.55.0

