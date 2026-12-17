Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510993;
	b=xWuQE2C1h3GETiDYXaNNaj73S4SH9CqHmF3n0+akC5phWw93jmQ4ri/OzU9ueroFpwig
	 1EaRx3CZ7Pn3snEWPKxzoqng0RWhiAl+4j/uG7BJM+PKW3GMAzrajOa6GZv381yRi40IX
	 cXgmN7lgT4wcpq2Oi2JVo7cMHQblpnz+DLhNsm79I8EJWjRJCwHaxvuIG3RE4kNF1k/sF
	 CC+SaUxq6/wVMHiSILFOFNm0Sytmxb5L1STKJRcQugUrN75AgPrUuE3vQ+ltbN3cL0vTA
	 Sg8XPxotvpb2dC7HrkfP+IgwaDOz0DSBXaQ7inA40F8mzfKNsebNeX1yvswVOsddYkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510993;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:
	 X-Spam-Level:X-Spam-Score;
	bh=7lwzbDSiM4IwOD6ZDluuKa1yeqIFYFK/TvLxlwedEC0=;
	b=JSIH7DBLXcFpeSk3yWjfYC5mtKlwLSODlU2WPh3KOOjeYrCbNUpCfOCnEpxCEX2TWDYG
	 fL9YvERQude1uM8LIfpJz9uxJ86Vx2b6UNdTRGNQCa69rS0ULRV3SvEH5jy8JhJ+YtKsS
	 3rMJKHwM2Tx8aOrXYzjOPawhYmRHR3kPi+cTwcNfknOQWGbTXkIXqduo/BqnQfanXjcPw
	 3wk5qJMsBO/jrRbuDCPKJqTkrXMOaCgVtI7Ppq+WvPPkqEZoP8nLp4ZyHR38oQs9IAtA0
	 6WkU7qQrbkf+u844QzZ7rhSySzmGS0Uwn8V/+Bj07Wkp8dABl/QvV0Cngim9g7pFGpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MzxMGwir;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=O2hs8Sax;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MzxMGwir;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=O2hs8Sax;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8457B606A329
	for <keyrings@vger.kernel.org>; Thu, 17 Dec 2026 12:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8457B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MzxMGwir;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=O2hs8Sax;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MzxMGwir;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=O2hs8Sax
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 4593322199;
	Thu, 17 Dec 2026 12:36:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797510990; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7lwzbDSiM4IwOD6ZDluuKa1yeqIFYFK/TvLxlwedEC0=;
	b=MzxMGwircPxnSkgndlgBM0iCESBINMYjb139dq9j54TeqYg9Xl81oAn+HvpVvrC7sAH4kX
	NWS5J3GpEzKsNpDv5VJNErQbftHtRwK8tKMFWkX3WVv4sMmGTG2XtsEr9BaobEc9PlC8db
	46WM27MowT0VRIPyzhcZkPs1lR3+dgw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797510990;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7lwzbDSiM4IwOD6ZDluuKa1yeqIFYFK/TvLxlwedEC0=;
	b=O2hs8SaxHWW1NcPn02PFxH15qaXY1ZyFwSycrRz/RkTu0Loo8z4VWDXPFDmH1Y2RGWQpjl
	WkOC211OUbbNALAA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=MzxMGwir;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=O2hs8Sax
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797510990; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7lwzbDSiM4IwOD6ZDluuKa1yeqIFYFK/TvLxlwedEC0=;
	b=MzxMGwircPxnSkgndlgBM0iCESBINMYjb139dq9j54TeqYg9Xl81oAn+HvpVvrC7sAH4kX
	NWS5J3GpEzKsNpDv5VJNErQbftHtRwK8tKMFWkX3WVv4sMmGTG2XtsEr9BaobEc9PlC8db
	46WM27MowT0VRIPyzhcZkPs1lR3+dgw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797510990;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7lwzbDSiM4IwOD6ZDluuKa1yeqIFYFK/TvLxlwedEC0=;
	b=O2hs8SaxHWW1NcPn02PFxH15qaXY1ZyFwSycrRz/RkTu0Loo8z4VWDXPFDmH1Y2RGWQpjl
	WkOC211OUbbNALAA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 200D213408;
	Thu, 17 Dec 2026 12:36:28 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id KxdWNEvXI2sMJwAAD6G6ig
	(envelope-from <hare@suse.de>); Thu, 17 Dec 2026 12:36:28 +0000
Message-ID: <25f587e8-3ca4-4968-836d-113827d2cb61@suse.de>
Date: Thu, 17 Dec 2026 13:36:18 +0100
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
Subject: Re: [PATCH v10 09/11] nvme: parse dhchap keys during option parsing
To: sashiko-reviews@lists.linux.dev, Hannes Reinecke <hare@kernel.org>,
 Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-9-2aa8028e00fa@kernel.org>
 <sashiko-outbox-273540@kernel.org>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <sashiko-outbox-273540@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4593322199
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.50 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[17];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -13.50

On 12/16/26 5:56 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] nvme: NULL dereference in nvme_auth_transform_key() on revoked
>    key
> - [Medium] nvme: unused nvme_keyring_validate() warning in sysfs.c
>    without NVME_KEYRING
> - [Medium] nvme: removing nvme_auth_stop() allows mid-handshake
>    DH-HMAC-CHAP key swaps
> - [Low] nvme: sysfs-nvme omits invalid-key error returns for
>    dhchap_secret
> --
> 
> commit ff60a921405050dfcd094f75e8b1436691206427
> Author: Hannes Reinecke <hare@kernel.org>
> 
> nvme: parse dhchap keys during option parsing
> 
> This commit parses DH-HMAC-CHAP secrets into 'dhchap' keyring entries
> during fabrics option parsing and stores key references in
> nvmf_ctrl_options instead of plain secret strings.  It also adds the
> kxchap_host_key and kxchap_ctrl_key sysfs attributes to expose the
> active key serials.
> 
>> diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
>> index 1826df9161d24..2602a4e32f9b9 100644
>> --- a/Documentation/ABI/stable/sysfs-nvme
>> +++ b/Documentation/ABI/stable/sysfs-nvme
>> @@ -183,6 +183,25 @@ Description:
>>   		Only available when CONFIG_NVME_HOST_AUTH is enabled and
>>   		for fabrics controllers.
>>   
>> +What:		/sys/class/nvme/nvmeX/kxchap_host_key
>> +What:		/sys/class/nvme/nvmeX/kxchap_ctrl_key
>> +Date:		December 2026
>> +KernelVersion:	7.4
>> +Contact:	Hannes Reinecke <hare@suse.de>
>> +Description:
>> +		kxchap_host_key: Shows the key serial (in hexadecimal format)
>> +		of the key containing the DH-HMAC-CHAP secret for this controller.
>> +		Reading returns an empty string if not set or an error code
>> +		if the key is invalid.
>> +
>> +		kxchap_ctrl_key: Shows the key serial (in hexadecimal format)
>> +		of the key containing
>> +		the DH-HMAC-CHAP controller secret for bidirectional authentication.
>> +		Same format as dhchap_key.
>> +
>> +		Only available when CONFIG_NVME_HOST_AUTH is enabled and
>> +		for fabrics controllers.
>> +
> 
> [Severity: Low]
> Should the adjacent dhchap_secret and dhchap_ctrl_secret documentation also
> be updated to note that reads now return negative error codes when the
> backing key is invalid?
> 
> dhchap_secret_show() and dhchap_ctrl_secret_show() now call
> nvme_dhchap_validate_key() and return errors such as -ENOKEY, -EKEYREVOKED,
> -EKEYEXPIRED, or -EKEYREJECTED instead of always returning a string.
> 
Updated the documentation.

> [ ... ]
> 
>> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
>> index 281f8e72b21c4..d1f57f715be0a 100644
>> --- a/drivers/nvme/host/sysfs.c
>> +++ b/drivers/nvme/host/sysfs.c
>> @@ -6,6 +6,8 @@
>>    */
>>   
>>   #include <linux/nvme-auth.h>
>> +#include <linux/nvme-keyring.h>
>> +#include <linux/key-type.h>
>>   #include <linux/blkdev.h>
>>   
>>   #include "nvme.h"
> 
> [Severity: Medium]
> Does this unconditional include break builds with CONFIG_NVME_CORE enabled
> and CONFIG_NVME_KEYRING disabled?
> 
> When CONFIG_NVME_KEYRING is disabled, include/linux/nvme-keyring.h defines
> the fallback stub for nvme_keyring_validate() as static without inline.
> Since sysfs.c is built unconditionally for nvme-core and never calls
> nvme_keyring_validate(), compiling with CONFIG_NVME_KEYRING=n triggers
> -Wunused-function and fails under CONFIG_WERROR=y.  Adding inline to the
> stub in include/linux/nvme-keyring.h would fix this.
> 
Already fixed with a previous patch.

> [ ... ]
> 
>> @@ -818,55 +820,74 @@ static ssize_t dhchap_secret_show(struct device *dev,
> [ ... ]
>>   static ssize_t dhchap_secret_store(struct device *dev,
>>   		struct device_attribute *attr, const char *buf, size_t count)
> [ ... ]
>> -	nvme_auth_stop(ctrl);
> [ ... ]
>> +	mutex_lock(&ctrl->dhchap_auth_mutex);
>> +	old_key = ctrl->host_key;
>> +	if (old_key) {
>> +		/* invalidate old per-controller key */
>> +		if (key_serial(old_key) != key_serial(ctrl->opts->dhchap_key)) {
>> +			dev_dbg(ctrl->device, "invalidate host key %08x\n",
>> +				key_serial(old_key));
>> +			do_invalidate = true;
>> +		}
>> +	}
>> +	ctrl->host_key = key;
>> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
> 
> [Severity: Medium]
> Can removing nvme_auth_stop(ctrl) here and in dhchap_ctrl_secret_store()
> allow ctrl->host_key or ctrl->ctrl_key to be swapped mid-handshake?
> 
> nvme_queue_auth_work() releases ctrl->dhchap_auth_mutex across the fabric
> Reply/Success1 round-trip.  If a concurrent re-authentication is running
> (for example from NVME_SC_AUTH_REQUIRED in nvme_complete_rq()), writing
> dhchap_ctrl_secret can replace ctrl->ctrl_key in between:
> 
> CPU0 (nvme_queue_auth_work)           CPU1 (dhchap_ctrl_secret_store)
> mutex_lock(&ctrl->dhchap_auth_mutex)
>    nvme_auth_dhchap_setup_host_response()
> mutex_unlock(&ctrl->dhchap_auth_mutex)
> send Reply / wait for Success1
>                                        mutex_lock(&ctrl->dhchap_auth_mutex)
>                                          ctrl->ctrl_key = new_key
>                                        mutex_unlock(&ctrl->dhchap_auth_mutex)
> receive Success1 (signed w/ old key)
> mutex_lock(&ctrl->dhchap_auth_mutex)
>    nvme_auth_dhchap_setup_ctrl_response()
>      <-- uses new_key, fails verification
> mutex_unlock(&ctrl->dhchap_auth_mutex)
> 
> This causes crypto_memneq() in nvme_auth_process_dhchap_success1() to fail
> and send FAILURE2 to the target.  Similarly, replacing ctrl->host_key while
> nvme_ctrl_auth_work() iterates over queues can authenticate different queues
> in the same pass with different keys.  Keeping nvme_auth_stop(ctrl) before
> updating the key avoids the race.
> 
Fixed with the next version.

> [ ... ]
> 
>> @@ -877,62 +898,125 @@ static ssize_t dhchap_ctrl_secret_show(struct device *dev,
> [ ... ]
>> +static ssize_t kxchap_host_key_show(struct device *dev,
>> +		struct device_attribute *attr, char *buf)
>> +{
>> +	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
>> +	struct key *key;
>> +	ssize_t count = 0, ret;
>> +
>> +	mutex_lock(&ctrl->dhchap_auth_mutex);
>> +	key = ctrl->host_key;
>> +	if (!key) {
>> +		mutex_unlock(&ctrl->dhchap_auth_mutex);
>> +		return 0;
>> +	}
>> +	down_read(&key->sem);
>> +	ret = nvme_dhchap_validate_key(key);
>> +	if (!ret)
>> +		count = sysfs_emit(buf, "0x%08x\n",
>> +				   key_serial(key));
>> +	up_read(&key->sem);
>> +	mutex_unlock(&ctrl->dhchap_auth_mutex);
>> +	return ret < 0 ? ret : count;
>> +}
>> +static DEVICE_ATTR_ADMIN_RO(kxchap_host_key);
> 
> [Severity: High]
> Can revoking a dhchap key whose serial is exposed here or via
> kxchap_ctrl_key cause a NULL pointer dereference in
> nvme_auth_transform_key()?
> 
> This patch validates keys with nvme_dhchap_validate_key() in sysfs and
> nvme_auth_init_ctrl(), but nvme_auth_transform_key() still checks only
> key_is_negative(key):
> 
> drivers/nvme/common/auth.c:nvme_auth_transform_key() {
> 	down_read(&key->sem);
> 	if (key_is_negative(key)) {
> 		pr_warn("%s: key %08x invalid\n",
> 			__func__, key_serial(key));
> 		up_read(&key->sem);
> 		return -ENOKEY;
> 	}
> 	key_len = user_read(key, NULL, 0);
> }
> 
> When key_revoke() revokes a dhchap key, key->state remains positive while
> user_revoke() clears key->payload to NULL.  On the next DH-HMAC-CHAP
> authentication, key_is_negative(key) returns false and user_read()
> dereferences upayload->datalen on a NULL payload.
> 
> Because key_is_negative(key) also ignores KEY_FLAG_INVALIDATED and key
> expiry, invalidated or expired keys continue to be accepted during
> authentication.  Calling nvme_dhchap_validate_key(key) under
> down_read(&key->sem) in nvme_auth_transform_key() would fix both.
> 
I have removed 'user_revoke()' in a previous patch, so this issue
doesn't occur anymore.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
