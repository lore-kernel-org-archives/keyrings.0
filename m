Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393984;
	b=4aXi0zE0JOT9CoMZ06MlyRbHLPewynmM+UJnjCpiZFL67IwSR6gBLcbai46ZpYwRhZIj
	 yJ2ENr6Lf0jH2ZHc29M1JFTSbDWBeBdAo7QkcIhd5fBAvjhz2mkWQ9va4Z1kSqr8qwB0U
	 ghdsMPlycOCmsBMLgvXqosMXB9WrovCS2FmVjXsh+/W9DZT4p3KQ1htwdNyqI6mwKfirh
	 qYj5NYAGm+R9+VeLm07OlBgsLGrO4ywVxoZXf5NMfxl+BWOGWz7dXS8cIdAJD6gh7rOIP
	 7XszYU6EOA0byqYrBJdhrC19vj3OOm8fGQ8BHknbl+r9H98aLLZlrEDRO4/3Tir+piA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393984;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=w96CnA4HnBXMpLD4tyI5PVFKQVzlH3+oTN4i6J2ylvA=;
	b=UQ0zLNnNMrbryh4ngq3N+5SG/hgSt8ky9YhxaVr2fNYFC8W5b0LCIWbx50Bs9I9YBnOW
	 QlG/zWo9EBQ/n+WVcY+jT5mH6ubAjsrz4/A2+OBzEAcl72DWnN9oPUk+7HHwAMH9zeFnC
	 6a5KzXI6pA0UkwSlJHiXtT+CEokM1dTph8fOKFq5hytdMugEeFCyZT0cm77f2slWmXQfc
	 8TmlxApZBahQxU3Tcp35mEleDsFGCr+dEv3BHnYTWfaaHwfga3LhhyrJQ7B4IB5zRc2OY
	 tZrUkI2FMSRN0U3RQjmuViR0jyydTJZ6iVbmhB1011cd5iLaS2sTPC8krrwFvZOBDZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BfO0W7F4;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D994606A32C;
	Fri,  4 Dec 2026 14:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D994606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BfO0W7F4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796393984; x=1827929984;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=w96CnA4HnBXMpLD4tyI5PVFKQVzlH3+oTN4i6J2ylvA=;
  b=BfO0W7F4H0NcOBnuW+yMy0vrc7ApFfVexJbEL8M2lspW4LoEKwY1E8ki
   aqquUY2YVxoM36Sdtmg2RZlB7LcljCgXyrzz1bMQdeJPdec0jXSwVFCrj
   vb/8UNrumClE9d1BKKBM5Tl/A3o+KKWKM0bwY2MIFm6qlahHfvtV5zlc3
   pO7J1RpnO0wtfDmmN7TR0iaILw2vkm2aRIZPLwgJhRcaXRfV3Px7xdQnP
   mlLfxyM4sGISFm/QGlZmoUu9nK96ZdFUD1f2T1Ye3jIljstr2X4LlqCbt
   RTEXagnyL0ATae1rZ8asA3oY7n6NsPGm9vvhV1fnMNXADWlzeVHAdvCsV
   A==;
X-CSE-ConnectionGUID: NnPuMwOzTty3VULBf/oKQw==
X-CSE-MsgGUID: h5xgBb28SK24DEKIpl0n/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5261194"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5261194"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:19:31 -0800
X-CSE-ConnectionGUID: uMp9hYK4Ss+4kYGW1utrYQ==
X-CSE-MsgGUID: 5YgDIjtFSBaUunTamDd1JA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13895413"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:19:19 -0800
Date: Fri, 4 Dec 2026 16:19:17 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
Cc: Ihor Odainyi <pv4k@odayny.com>, Antoine Sidem <sidemantoine@gmail.com>,
	Aditya Garg <aditya.garg@linux.dev>,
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
	Andy Shevchenko <andy@kernel.org>, Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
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
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Message-ID: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-3-atharvatiwarilinuxdev@gmail.com>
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
In-Reply-To: <20261204131619.5059-3-atharvatiwarilinuxdev@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 08:12:42AM -0500, Atharva Tiwari wrote:
> Add a backend that talks to the SMC on Intel Macs over ACPI.
> It supports the old I/O port interface, and also MMIO and
> interrupt-driven completion, which applesmc doesn't have.
> If an interrupt is missed it falls back to polling.
> 
> This is the base that lets the macsmc drivers replace
> applesmc.

...

> +#include <linux/acpi.h>
> +#include <linux/bits.h>

> +#include <linux/byteorder/generic.h>

Wrong, the asm/byteorder.h has to be used.

> +#include <linux/cleanup.h>
> +#include <linux/compiler.h>
> +#include <linux/completion.h>
> +#include <linux/device.h>
> +#include <linux/devm-helpers.h>
> +#include <linux/interrupt.h>
> +#include <linux/io.h>

> +#include <linux/ioport.h>

> +#include <linux/iopoll.h>

With this, io.h is not required.

> +#include <linux/kfifo.h>
> +#include <linux/mfd/macsmc.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm.h>
> +#include <linux/reboot.h>
> +#include <linux/spinlock.h>
> +#include <linux/time.h>
> +#include <linux/types.h>
> +#include <linux/unaligned.h>
> +#include <linux/workqueue.h>

...

> +#define SMC_TIMEOUT_MS			1000

Why not (1 * MSEC_PER_SEC) here ?

...

> +struct apple_smc_acpi {
> +	struct device *dev;
> +
> +	u8 __iomem *iomem_base;
> +	u32 iomem_base_addr, iomem_base_size;
> +	bool is_mmio;
> +
> +	u16 port_base;
> +	bool has_port;
> +
> +	int irq;

> +	bool has_interrupt;

Why? Isn't non-positive value means no interrupt?

> +	bool interrupt_enabled;

Why? Isn't IRQ core provides something for this?

> +	struct completion cmd_done;
> +
> +	struct blocking_notifier_head event_handlers;
> +	struct work_struct shutdown_work;
> +	struct work_struct notifier_work;
> +
> +	DECLARE_KFIFO(event_fifo, u8, 64);
> +	/* Protects event_fifo, shared between the IRQ handler and notifier_work */
> +	spinlock_t event_lock;
> +};
> +
> +

Why double blank line?

> +static int apple_smc_acpi_port_wait(struct apple_smc_acpi *smc, u8 val, u8 mask)
> +{
> +	u8 status;
> +	int ret;
> +
> +	if (smc->interrupt_enabled) {
> +		reinit_completion(&smc->cmd_done);
> +		if (wait_for_completion_timeout(&smc->cmd_done,
> +					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
> +			return 0;
> +
> +		smc->interrupt_enabled = 0;
> +		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
> +	}
> +
> +	ret = read_poll_timeout(inb, status, (status & mask) == val,
> +				USEC_PER_MSEC, SMC_TIMEOUT_MS * USEC_PER_MSEC,
> +				false, smc->port_base + SMC_IO_CMD_PORT);
> +	if (ret)
> +		dev_dbg(smc->dev, "port/wait: timeout value:%u, mask:%u\n", val, mask);
> +
> +	return ret;
> +}

...

> +static int apple_smc_acpi_port_write_key(struct apple_smc_acpi *smc, smc_key key)
> +{
> +	int i;
> +
> +	for (i = 3; i >= 0; i--) {
> +		if (apple_smc_acpi_port_write_byte(smc, (key >> (i * 8)) & 0xff))
> +			return -EIO;
> +	}

Missing blank line.

> +	return 0;

This should use proper __be32 type instead.

> +}
> +
> +static int apple_smc_acpi_port_valid(struct apple_smc_acpi *smc)
> +{
> +	int ret;

> +	ret = apple_smc_acpi_port_wait(smc, 0, SMC_IO_STATUS_BUSY);
> +	if (!ret)

Huh?! This is way non-standard. Don't do that.
This is a semantic mistake.

> +		return ret;
> +
> +	ret = apple_smc_acpi_port_write_cmd(smc, SMC_MSG_READ_KEY);
> +	if (ret)
> +		return ret;
> +
> +	return apple_smc_acpi_port_wait(smc, 0, SMC_IO_STATUS_BUSY);
> +}

...

> +static const struct acpi_device_id apple_smc_acpi_ids[] = {
> +	{"APP0001", 0},
> +	{}
> +};

Where have you been last half a year?

-- 
With Best Regards,
Andy Shevchenko


