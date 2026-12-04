Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404725;
	b=kUil6IPjQeqSCIan8M/AcT8Z7W7LNX2eYYBrRN64D1y7xUjpMaYZ+0U79/Ec/bwwg6Ht
	 ohyG0ptEzzCEq+QZTe379VjJ+ABk4t1nvI9LUeRtLTnvkXLi1Bx0w/nPXEtxfIzWsIkM5
	 AwE2jCi9lVz/BkhAApibsUwg3S8HHH5hM4OTYUgxTFQCsFkDdes++WyLo5ursMtq785zM
	 2SyIOx3NCiB3fH5S1yz2tK1QZ61fvqNF7yeAfUkWT3h75kfnBh12vFa5lh4lvHcZ3hZS6
	 /QwzCrryBTttu3oRka+HSWQlFV9M35IQ9TbAFpWl8VmekcUk9gxMKyd1gfOvZPjqEAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404725;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=nUd/6BQ0MhicYhA2AwgFFt9OmmLoRH8BZX/p5yX+C2g=;
	b=t071zKqWqpvU1RAQhgQnaI2A+C7l4hFD1wFW/ixcKZxs0QYiYGCly0s5TY/3VLlyp7Zt
	 KnvyXvTS59uD/plV9uOANERHFz4+5DLNVXm73hnmR0q+rCMpzjHihs4FniaZAFFWoMwSC
	 5oiyLdVTAm3hqZjhaeoBjVs+A2R7FYYzewn26uqahMwF6RO1XnfRDk1DTrtMhrcc7Ecj/
	 46C9q7fD+FIRWRb41kt2+QVGECLREgfLzOewBRnxbvMYzgu2zahDBswIlzlPze4CLog2Q
	 /h1v6fNw76Q8tJ/hAwIsDLIDDpFeWB5grsijeRUc3B9Pwn1MEcpvZrgejsF25LpMpEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VLvCtyZF;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C225B606A32C;
	Fri,  4 Dec 2026 17:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C225B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VLvCtyZF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796404725; x=1827940725;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=nUd/6BQ0MhicYhA2AwgFFt9OmmLoRH8BZX/p5yX+C2g=;
  b=VLvCtyZFfNKoWoEj4DkscVaChOJSSnNmyCgmKATyR5MC+Uqyuz4/g02g
   zvkJQ9m2w2E1x4sFOAqXVV/2R+frcqvIZn0o4JBKaZk3AvQhXaZuJE4CM
   OMz4M9qzZHbnKNOcn0dF01/3vjRzKdwUm9rSMEcSUnYiJ70OewRLS4t6q
   1und190veLQ7Lp4jCDx2rpmg4mQ5+Gp68C3V1QcQF1WI5q7msnJS8TGhS
   VV7oBlOfYWANa0kOLOrRAb2P06dEOnA6FAVla6gTK6pqsxr+PAU+tV2ww
   RFioFpNChSgZk1scCc66RasCSjzyC501EqWANPFW5BqfVNdXIOA+A8D3e
   A==;
X-CSE-ConnectionGUID: FFIhCh13QWCtOAhkT3jxFw==
X-CSE-MsgGUID: jLAl47JIS6q7hKxfRdEmWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5278595"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5278595"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:18:44 -0800
X-CSE-ConnectionGUID: I4K7vG0bTDizDupzS6ws2Q==
X-CSE-MsgGUID: F0DlMDyZRx6LjIwBr0l9ZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13926341"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:18:32 -0800
Date: Fri, 4 Dec 2026 19:18:30 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Aditya Garg <aditya.garg@linux.dev>
Cc: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>,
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
	Nuno =?utf-8?B?U++/vQ==?= <nuno.sa@analog.com>,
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
Subject: Re: [PATCH 07/14] rtc: add support for x86 macs in macsmc-rtc
Message-ID: <axL15pfWO45umSOC@ashevche-desk.local>
References: <axLzJ855jcuues_Q@ashevche-desk.local>
 <1D792D87-F2C1-4A9C-A12B-5461A7B39660@linux.dev>
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1D792D87-F2C1-4A9C-A12B-5461A7B39660@linux.dev>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 10:40:34PM +0530, Aditya Garg wrote:
> > On 4 Dec 2026, at 10:37 PM, Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> > On Fri, Dec 04, 2026 at 08:18:54PM +0530, Aditya Garg wrote:
> >>> On 04-Dec-26 07:42 PM, Andy Shevchenko wrote:
> >>> On Fri, Dec 04, 2026 at 08:12:47AM -0500, Atharva Tiwari wrote:

...

> >> Pretty much same as what Asahi Linux did.
> > 
> > Is Asahi Linux now the Golden Standard for the Linux kernel patches?
> 
> What I am quoting are patches that are upstreamed into the kernel. I believe
> they had similar vigorous review like these. Nevertheless, Sven has pointed
> out the errors here.

I understand, but sometimes bad code appears in the kernel because of "business
needs", I saw so many times that even authored by Intel.

-- 
With Best Regards,
Andy Shevchenko


